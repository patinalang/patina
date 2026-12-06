//! Commutes a common pattern (specifically in for-loop desugars) of
//!
//! ```
//! match (match x { 1 => return_A(), 2 => return_B() }) {
//!     A => Foo,
//!     B => Bar,
//! }
//! ```
//!
//! to
//!
//! ```
//! match x {
//!     1 => Foo,
//!     2 => Bar,
//! }
//! ```
//!
//! in order to get rid of intermediate states, *especially* ADT-wrapping that can mess
//! up binary optimization, as threading binary through e.g. a tuple in-between submatches
//! loses the match context.
//!
//! The code example above is at least the intention! The reality is a bit more messy.
//! The name is a slight misnomer because we're not literally checking for match-in-match,
//! and we're also not matching A with A and B with B directly, like above. We're also only
//! targeting for loops, as their desugar is exactly this shape we want to rewrite.
//!
//! Instead, we build an unoptimized shape that `erlc` then reduces through success typing:
//!
//! ```
//! match x {
//!     1 => match return_A() {
//!         A => Foo,
//!         B => Bar,
//!     }
//!     2 => match return_B() {
//!         A => Foo,
//!         B => Bar,
//!     }
//! }
//! ```
//!
//! But that's also a simplification, because in reality we outline Foo and Bar to a common label,
//! and replace their arms with jumps.

use rustc_middle::erl::etir::{self, Arm, ExprId, ExprKind, Join, JoinId, MatchSource};
use rustc_middle::span_bug;
use rustc_middle::ty::Ty;
use rustc_span::Span;

use crate::BodyBuildCx;

impl<'tcx> BodyBuildCx<'tcx> {
    pub(super) fn fold_case_of_case(&mut self) {
        for id in self.body.exprs.indices() {
            let etir::Expr { ref kind, ty, span } = self.body[id];
            if let ExprKind::Match {
                scrutinee,
                ref arms,
                match_source: MatchSource::ForLoopDesugar | MatchSource::TryDesugar(_),
            } = *kind
                && let leaves = Leaves::collect(self, scrutinee)
                && !leaves.known.is_empty()
            {
                let kind = self.do_fold_case_of_case(scrutinee, arms.clone(), &leaves, ty, span);
                self.body.exprs[id].kind = kind;
            }
        }
    }

    fn do_fold_case_of_case(
        &mut self,
        scrutinee: ExprId,
        arms: Box<[Arm]>,
        leaves: &Leaves,
        ty: Ty<'tcx>,
        span: Span,
    ) -> ExprKind<'tcx> {
        let outer_match_joins: Vec<JoinId> = arms
            .iter()
            .map(|arm| {
                self.body.joins.push(Join { body: arm.body, value: None, params: Box::new([]) })
            })
            .collect();

        for &leaf in leaves.known.iter().chain(&leaves.opaque) {
            let etir::Expr { ref kind, ty: leaf_ty, span: leaf_span } = self.body[leaf];
            let value = self.push_expr(kind.clone(), leaf_ty, leaf_span);

            let arms: Box<[Arm]> = std::iter::zip(&arms, &outer_match_joins)
                .map(|(arm, &join)| {
                    let jump =
                        self.push_expr(ExprKind::Jump { target: join, value: None }, ty, arm.span);
                    Arm { pattern: arm.pattern, guard: arm.guard, body: jump, span: arm.span }
                })
                .collect();

            let leaf = &mut self.body.exprs[leaf];
            leaf.kind =
                ExprKind::Match { scrutinee: value, arms, match_source: MatchSource::CaseOfCase };
            leaf.ty = ty;
        }

        // The scrutinee and everything on its path now evaluates to the type of the match
        // that we put inside.
        for &node in &leaves.path {
            self.body.exprs[node].ty = ty;
        }

        let Some((&first, rest)) = outer_match_joins.split_first() else {
            span_bug!(span, "`for` loop or `?` match without arms")
        };

        ExprKind::Join { join: first, body: self.wrap_in_joins(rest.iter().copied(), scrutinee) }
    }
}

#[derive(Default)]
struct Leaves {
    /// All the expressions on the path to the leaves.
    path: Vec<ExprId>,
    /// The values of a known shape that the `expr` can evaluate to.
    /// We want at least one "known" shape to trigger the optimization.
    known: Vec<ExprId>,
    /// The other values the `expr` can evaluate to.
    opaque: Vec<ExprId>,
}

impl Leaves {
    fn collect(cx: &BodyBuildCx<'_>, expr: ExprId) -> Leaves {
        let mut found = Leaves::default();
        found.visit(cx, expr);
        found
    }

    /// Finds every tail-position value that the expression evaluates to (the "leaves").
    /// If the value is something concrete, like an Adt or Literal, add that leaf expression
    /// to `known`. If it's unclear, like a call to another function, add it to `opaque`.
    /// Every expression visited on the way to leaves is added to `path`.
    fn visit(&mut self, cx: &BodyBuildCx<'_>, expr: ExprId) {
        let node = &cx.body[expr];
        if node.ty.is_never() {
            return;
        }

        match node.kind {
            ExprKind::Block(ref exprs) => match exprs.last() {
                Some(&tail) => {
                    self.path.push(expr);
                    self.visit(cx, tail);
                }
                None => self.opaque.push(expr),
            },
            ExprKind::Match { ref arms, .. } => {
                self.path.push(expr);
                for arm in arms {
                    self.visit(cx, arm.body);
                }
            }
            ExprKind::Receive { ref arms, ref after } => {
                self.path.push(expr);
                for arm in arms {
                    self.visit(cx, arm.body);
                }
                if let Some(after) = after {
                    self.visit(cx, after.body);
                }
            }
            ExprKind::Join { join, body } => {
                self.path.push(expr);
                self.visit(cx, body);
                self.visit(cx, cx.body[join].body);
            }
            ExprKind::Adt(_)
            | ExprKind::Tuple { .. }
            | ExprKind::List { .. }
            | ExprKind::Literal(..) => self.known.push(expr),
            _ => self.opaque.push(expr),
        }
    }
}
