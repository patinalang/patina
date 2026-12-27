use std::ops::Deref;

use rustc_data_structures::smallvec::{SmallVec, smallvec};
use rustc_middle::erl::etir::{self, ExprId, JoinId, LoopId, VarId};
use rustc_middle::erl::to_atom_symbol;
use rustc_span::{Span, Symbol, kw};

use crate::compile::translate::{BodyCx, Function};
use crate::erlang::abstract_format as eaf;

impl<'a, 'tcx: 'arena, 'arena> BodyCx<'a, 'tcx, 'arena> {
    pub(super) fn translate_loop(
        &mut self,
        span: Span,
        id: LoopId,
        body: ExprId,
        exit: Option<JoinId>,
    ) -> eaf::Expr<'arena> {
        let afb = &self.translator.afb;
        let name =
            to_atom_symbol(format!("{}$patina_loop_{}", self.fn_name.unescaped(), id.index()));

        let loop_ = &self.etir[id];
        let params: SmallVec<[_; 2]> =
            loop_.reassigned.iter().chain(&loop_.captured).copied().collect();

        let (loop_body, _) =
            self.with_scope(|cx| cx.translate_loop_body(span, name, &params, body, exit));

        let clause = afb.clause(span, self.var_pats(span, &params), None, loop_body);
        self.lifted.push(Function {
            span,
            name,
            clauses: smallvec![clause],
            exported: false,
            lifted: Vec::new(),
        });

        let call_loop =
            afb.expr_local_call(span, afb.expr_atom(span, name), self.var_exprs(span, &params));

        match exit {
            Some(exit) => self.loop_exit_join(span, exit, call_loop),
            None => call_loop,
        }
    }

    fn translate_loop_body(
        &mut self,
        span: Span,
        name: Symbol,
        params: &[VarId],
        body: ExprId,
        exit: Option<JoinId>,
    ) -> eaf::Expr<'arena> {
        let afb = &self.translator.afb;

        let body = self.translate_expr(body);
        let recurse =
            afb.expr_local_call(span, afb.expr_atom(span, name), self.var_exprs(span, params));
        let body = afb.expr_block(span, [body, recurse]);

        match exit {
            // Optimization: if we know of an exit from this loop (as is usual), we can hoist it inside
            // the loop, and avoid dispatch cost of a cross-frame jump in patina_compile_server.
            Some(exit) => self.loop_exit_jump(span, exit, body),
            None => body,
        }
    }

    fn var_pats(&self, span: Span, ids: &[VarId]) -> impl Iterator<Item = eaf::Pattern<'arena>> {
        let afb = &self.translator.afb;
        ids.iter().map(move |&id| {
            let var = self.scopes.fetch_var(id);
            afb.pat_var(span, var.erl_name)
        })
    }

    fn var_exprs(&self, span: Span, ids: &[VarId]) -> impl Iterator<Item = eaf::Expr<'arena>> {
        let afb = &self.translator.afb;
        ids.iter().map(move |&id| {
            let var = self.scopes.fetch_var(id);
            afb.expr_var(span, var.erl_name)
        })
    }

    fn loop_exit_join(
        &mut self,
        span: Span,
        exit: JoinId,
        call_loop: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        let afb = &self.translator.afb;
        let etir::Join { value, ref params, .. } = self.etir[exit];

        let state: SmallVec<[eaf::Pattern; 1]> = value
            .into_iter()
            .chain(params.iter().copied())
            .map(|var| self.translate_assignee(span, var))
            .collect();

        let match_loop_result = match *state.deref() {
            [] => call_loop,
            [item] => afb.expr_match(span, item, call_loop),
            _ => afb.expr_match(span, afb.pat_tuple(span, state), call_loop),
        };

        let result = self.translate_expr(self.etir[exit].body);
        afb.expr_block(span, [match_loop_result, result])
    }

    /// Returns the loop's result from the exit: its value, if any, and its params.
    fn loop_exit_jump(
        &mut self,
        span: Span,
        exit: JoinId,
        loop_body: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        let afb = &self.translator.afb;

        let (exit_clause, _) = self.with_scope(|cx| {
            let pattern = cx.bind_join_args(span, exit);
            let etir::Join { value, ref params, .. } = cx.etir[exit];
            let state: SmallVec<[eaf::Expr<'arena>; 1]> = value
                .into_iter()
                .chain(params.iter().copied())
                .map(|var| cx.translate_var_ref(span, var))
                .collect();

            let body = match state.as_slice() {
                &[item] => item,
                _ => afb.expr_tuple(span, state),
            };

            afb.clause(span, [pattern], None, body)
        });

        let body_clause = afb.clause(span, [afb.pat_var(span, kw::Underscore)], None, loop_body);
        afb.expr_case(span, afb.expr_nil(span), [exit_clause, body_clause])
    }
}
