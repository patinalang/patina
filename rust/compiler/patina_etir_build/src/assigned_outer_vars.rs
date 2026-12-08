use rustc_data_structures::fx::{FxHashMap, FxHashSet, FxIndexMap, FxIndexSet};
use rustc_index::{IndexSlice, IndexVec};
use rustc_middle::bug;
use rustc_middle::erl::etir::visit::{self, Visitor};
use rustc_middle::erl::etir::{
    Body, CatchArm, Expr, ExprId, ExprKind, JoinId, LoopId, Pat, PatId, PatKind, VarId,
};

use crate::BodyBuildCx;

impl BodyBuildCx<'_> {
    /// Analyzes which parameters have to be passed in to loop helpers / joins, and which vars have
    /// to be returned out of loop helpers.
    /// Fills in `etir::Loop.reassigned`, `etir::Loop.captured` and `etir::Join.params`.
    pub(super) fn analyze_assigned_outer_vars(&mut self) {
        let body = &mut self.body;
        let mut captures = Captures {
            body,
            scope: ScopeFacts::default(),
            loops: IndexVec::from_fn_n(|_| ScopeFacts::default(), body.loops.len()),
            joins: Vec::with_capacity(body.joins.len()),
            position: 0,
            last_read: FxHashMap::default(),
        };
        captures.visit_expr_id(&body.value);
        let Captures { loops, joins, last_read, .. } = captures;

        let mut join_params = IndexVec::from_elem_n(None, body.joins.len());
        for (join, facts) in joins.into_iter().rev() {
            join_params[join] = Some(facts.join_params(&join_params, &last_read));
        }
        for (loop_, facts) in body.loops.iter_mut().zip(loops) {
            let inputs = facts.resolve_inputs(&join_params);
            loop_.reassigned = reassigned_vars(&inputs).collect();
            loop_.captured = inputs
                .into_iter()
                .filter_map(|(var, reassigned)| (!reassigned).then_some(var))
                .collect();
        }
        for (join, params) in body.joins.iter_mut().zip(join_params) {
            join.params = params.unwrap_or_default();
        }
    }
}

struct Captures<'etir, 'tcx> {
    body: &'etir Body<'tcx>,
    scope: ScopeFacts,
    loops: IndexVec<LoopId, ScopeFacts>,
    /// In post-order: a join comes after the joins nested in it.
    joins: Vec<(JoinId, JoinFacts)>,
    /// The position of the last visited expression or pattern, in visiting order.
    position: u32,
    /// The last position each variable is read at.
    last_read: FxHashMap<VarId, u32>,
}

#[derive(Default)]
struct ScopeFacts {
    /// Variables from outer scopes that are used inside the scope, `true` if they're reassigned.
    used: FxIndexMap<VarId, bool>,
    /// Variables that are bound inside the scope.
    bound: FxHashSet<VarId>,
    /// The external joins that the scope jumps to. A jump reads its join's params.
    jumps: FxIndexSet<JoinId>,
}

impl ScopeFacts {
    /// What the scope needs from the outside: `used`, plus the params of the joins it jumps to.
    fn resolve_inputs(
        self,
        join_params: &IndexSlice<JoinId, Option<Box<[VarId]>>>,
    ) -> FxIndexMap<VarId, bool> {
        let mut used = self.used;
        for &join in &self.jumps {
            let Some(params) = &join_params[join] else {
                bug!("params of {join:?} are needed before they're known");
            };
            for &var in params {
                if !self.bound.contains(&var) {
                    used.entry(var).or_insert(false);
                }
            }
        }
        used
    }

    fn use_var(&mut self, var: VarId, reassigned: bool) {
        if self.bound.contains(&var) {
            return;
        }

        *self.used.entry(var).or_default() |= reassigned;
    }

    fn assimilate(&mut self, inner: &ScopeFacts) {
        for (&var, &reassigned) in &inner.used {
            self.use_var(var, reassigned);
        }
        self.bound.extend(inner.bound.iter().copied());
        self.jumps.extend(inner.jumps.iter().copied());
    }
}

struct JoinFacts {
    /// The facts of the join's body, i.e. the code that jumps to the join.
    body: ScopeFacts,
    /// The facts of the code the join jumps to.
    landing: ScopeFacts,
    /// The last position in the join's body.
    body_end: u32,
}

impl JoinFacts {
    fn join_params(
        self,
        join_params: &IndexSlice<JoinId, Option<Box<[VarId]>>>,
        last_read: &FxHashMap<VarId, u32>,
    ) -> Box<[VarId]> {
        let reassigned = reassigned_vars(&self.body.used)
            .filter(|var| last_read.get(var).is_some_and(|&read| read > self.body_end));
        let inputs = self.landing.resolve_inputs(join_params);
        let read_body_bindings = inputs.into_keys().filter(|var| self.body.bound.contains(var));
        reassigned.chain(read_body_bindings).collect()
    }
}

impl<'etir, 'tcx> Captures<'etir, 'tcx> {
    fn with_scope(&mut self, f: impl FnOnce(&mut Self)) -> ScopeFacts {
        let outer = std::mem::take(&mut self.scope);
        f(self);
        let inner = std::mem::replace(&mut self.scope, outer);
        self.scope.assimilate(&inner);
        inner
    }
}

impl<'etir, 'tcx: 'etir> Visitor<'etir, 'tcx> for Captures<'etir, 'tcx> {
    fn etir(&self) -> &'etir Body<'tcx> {
        self.body
    }

    fn visit_expr(&mut self, _id: ExprId, expr: &'etir Expr<'tcx>) {
        self.position += 1;

        match &expr.kind {
            ExprKind::Var(var) => {
                self.scope.use_var(*var, false);
                self.last_read.insert(*var, self.position);
            }
            ExprKind::Declare { vars } => {
                self.scope.bound.extend(vars.iter().copied());
            }
            ExprKind::Loop { id, body: _ } => {
                self.loops[*id] = self.with_scope(|s| visit::walk_expr(s, expr));

                // Fake a read of every touched variable at the end of the loop.
                // This is corresponding to "let's loop again".
                self.position += 1;
                for (&used, _) in &self.loops[*id].used {
                    self.last_read.insert(used, self.position);
                }
            }
            ExprKind::Jump { target, value: _ } => {
                self.scope.jumps.insert(*target);
                visit::walk_expr(self, expr);
            }
            ExprKind::Join { join, body } => {
                let body = self.with_scope(|s| s.visit_expr_id(body));
                let body_end = self.position;
                let landing = self.with_scope(|s| {
                    // Nobody cares that Join uses its own fresh var,
                    // but we include it here for completeness.
                    let join = &s.body[*join];
                    s.scope.bound.extend(join.value);
                    s.visit_expr_id(&join.body)
                });

                // These jumps are not external from this scope up.
                self.scope.jumps.shift_remove(join);

                self.joins.push((*join, JoinFacts { body, landing, body_end }));
            }
            _ => visit::walk_expr(self, expr),
        }
    }

    fn visit_pat(&mut self, _id: PatId, pat: &'etir Pat<'tcx>) {
        self.position += 1;

        match pat.kind {
            PatKind::Pin { var } => {
                self.scope.use_var(var, false);
                self.last_read.insert(var, self.position);
            }
            PatKind::Assignee { var } => self.scope.use_var(var, true),
            PatKind::Binding { var, .. } => {
                self.scope.bound.insert(var);
            }
            _ => {}
        }
        visit::walk_pat(self, pat);
    }

    fn visit_catch_arm(&mut self, arm: &'etir CatchArm) {
        if let Some(var) = arm.stacktrace {
            self.scope.bound.insert(var);
        }
        visit::walk_catch_arm(self, arm);
    }
}

fn reassigned_vars(used: &FxIndexMap<VarId, bool>) -> impl Iterator<Item = VarId> {
    used.iter().filter_map(|(&var, &reassigned)| reassigned.then_some(var))
}
