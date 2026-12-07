//! Convenience functions for building Erlang Abstract Format (eaf) nodes.
use rustc_arena::DroplessArena;
use rustc_data_structures::flat_map_in_place::FlatMapInPlace;
use rustc_span::source_map::SourceMap;
use rustc_span::{ByteSymbol, Ident, Span, Symbol, sym};

use crate::erlang::abstract_format as eaf;
use crate::num_utils::trim_trailing_zeroes;

pub(crate) trait IntoAnno {
    fn into_anno(self, source_map: &SourceMap) -> eaf::Anno;
}

impl IntoAnno for Span {
    fn into_anno(self, source_map: &SourceMap) -> eaf::Anno {
        // If we're in a macro, point to the macro's outermost callsite.
        let loc = source_map.lookup_char_pos(self.source_callsite().lo());
        eaf::Anno { line: loc.line as u32, column: (loc.col.0 + 1) as u32 }
    }
}

impl IntoAnno for eaf::Anno {
    fn into_anno(self, _source_map: &SourceMap) -> eaf::Anno {
        self
    }
}

/// Convenience constructors for Erlang Abstract Format nodes.
pub(crate) struct EafBuilder<'sm, 'arena> {
    source_map: &'sm SourceMap,
    arena: &'arena DroplessArena,
}

impl<'sm, 'arena> EafBuilder<'sm, 'arena> {
    pub(crate) fn new(source_map: &'sm SourceMap, arena: &'arena DroplessArena) -> Self {
        Self { source_map, arena }
    }

    pub(crate) fn pat_atom(&self, span: impl IntoAnno, name: Symbol) -> eaf::Pattern<'arena> {
        eaf::Pattern::AtomicLiteral(eaf::AtomicLiteral::Atom(
            span.into_anno(self.source_map),
            name.into(),
        ))
    }

    pub(crate) fn pat_int(&self, span: impl IntoAnno, value: u128) -> eaf::Pattern<'arena> {
        eaf::Pattern::AtomicLiteral(eaf::AtomicLiteral::Integer(
            span.into_anno(self.source_map),
            self.biguint(value),
        ))
    }

    pub(crate) fn pat_char(&self, span: impl IntoAnno, value: char) -> eaf::Pattern<'arena> {
        eaf::Pattern::AtomicLiteral(eaf::AtomicLiteral::Char(
            span.into_anno(self.source_map),
            value,
        ))
    }

    pub(crate) fn pat_string(&self, span: impl IntoAnno, s: &str) -> eaf::Pattern<'arena> {
        eaf::Pattern::AtomicLiteral(eaf::AtomicLiteral::String(
            span.into_anno(self.source_map),
            self.charlist(s),
        ))
    }

    fn charlist(&self, s: &str) -> eaf::Charlist<'arena> {
        eaf::Charlist(if s.is_empty() { "" } else { self.arena.alloc_str(s) })
    }

    pub(crate) fn pat_float(&self, span: impl IntoAnno, value: f64) -> eaf::Pattern<'arena> {
        eaf::Pattern::AtomicLiteral(eaf::AtomicLiteral::Float(
            span.into_anno(self.source_map),
            value,
        ))
    }

    pub(crate) fn pat_binary_bytes(
        &self,
        span: impl IntoAnno,
        bytes: &[u8],
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        let elements = bytes.iter().map(|&byte| {
            let value = self.arena.alloc(self.pat_int(anno, byte as u128));
            eaf::BinElement {
                anno,
                value,
                size: eaf::BinElemSize::Default,
                tsl: eaf::BinElemTsl::Default,
            }
        });
        eaf::Pattern::Bin(anno, self.arena.alloc_from_iter(elements))
    }

    pub(crate) fn pat_binary_string(&self, span: impl IntoAnno, s: Symbol) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        let value = self.pat_string(anno, s.as_str());
        let elem = self.pat_binary_element(anno, value, None, Some([eaf::Tsl::Utf8]));
        self.pat_binary(anno, [elem])
    }

    pub(crate) fn pat_binary_element(
        &self,
        span: impl IntoAnno,
        value: eaf::Pattern<'arena>,
        size: Option<eaf::BinElemSize<'arena>>,
        tsl: Option<impl IntoIterator<Item = eaf::Tsl>>,
    ) -> eaf::BinElement<'arena, eaf::Pattern<'arena>> {
        let anno = span.into_anno(self.source_map);
        let size = size.unwrap_or(eaf::BinElemSize::Default);
        let tsl = tsl
            .map(|tsl| eaf::BinElemTsl::Tsl(self.arena.alloc_from_iter(tsl)))
            .unwrap_or(eaf::BinElemTsl::Default);
        eaf::BinElement { anno, value: self.arena.alloc(value), size, tsl }
    }

    pub(crate) fn pat_binary(
        &self,
        span: impl IntoAnno,
        elements: impl IntoIterator<Item = eaf::BinElement<'arena, eaf::Pattern<'arena>>>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        eaf::Pattern::Bin(anno, self.arena.alloc_from_iter(elements))
    }

    pub(crate) fn bin_elem_size(&self, size: eaf::Expr<'arena>) -> eaf::BinElemSize<'arena> {
        eaf::BinElemSize::Size(self.arena.alloc(size))
    }

    pub(crate) fn pat_unary_op(
        &self,
        span: impl IntoAnno,
        op: eaf::UnaryOp,
        pat: eaf::Pattern<'arena>,
    ) -> eaf::Pattern<'arena> {
        eaf::Pattern::UnaryOp(span.into_anno(self.source_map), op, self.arena.alloc(pat))
    }

    pub(crate) fn expr_atom(&self, span: impl IntoAnno, name: Symbol) -> eaf::Expr<'arena> {
        eaf::Expr::AtomicLiteral(eaf::AtomicLiteral::Atom(
            span.into_anno(self.source_map),
            name.into(),
        ))
    }

    // TODO: BigUInt literals
    pub(crate) fn expr_int(&self, span: impl IntoAnno, value: u128) -> eaf::Expr<'arena> {
        eaf::Expr::AtomicLiteral(eaf::AtomicLiteral::Integer(
            span.into_anno(self.source_map),
            self.biguint(value),
        ))
    }

    fn biguint(&self, value: u128) -> eaf::BigUInt<'arena> {
        let bytes = value.to_le_bytes();
        let slice = self.arena.alloc_slice(trim_trailing_zeroes(&bytes));
        eaf::BigUInt(slice)
    }

    pub(crate) fn expr_char(&self, span: impl IntoAnno, value: char) -> eaf::Expr<'arena> {
        eaf::Expr::AtomicLiteral(eaf::AtomicLiteral::Char(span.into_anno(self.source_map), value))
    }

    pub(crate) fn expr_float(&self, span: impl IntoAnno, value: f64) -> eaf::Expr<'arena> {
        eaf::Expr::AtomicLiteral(eaf::AtomicLiteral::Float(span.into_anno(self.source_map), value))
    }

    /// List-based string literal.
    pub(crate) fn expr_string(&self, span: impl IntoAnno, s: Symbol) -> eaf::Expr<'arena> {
        let chars = self.charlist(s.as_str());
        eaf::Expr::AtomicLiteral(eaf::AtomicLiteral::String(span.into_anno(self.source_map), chars))
    }

    /// UTF-8 encoded binary string literal.
    pub(crate) fn expr_binary_string(&self, span: impl IntoAnno, s: Symbol) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let value = self.expr_string(anno, s);
        let elem = self.expr_binary_element(anno, value, None, Some([eaf::Tsl::Utf8]));
        self.expr_binary(anno, [elem])
    }

    /// Binary literal made out of single-byte ints.
    pub(crate) fn expr_binary_bytes(
        &self,
        span: impl IntoAnno,
        s: ByteSymbol,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let elems = s.as_byte_str().iter().map(|&b| {
            let value = self.expr_int(anno, b as u128);
            self.expr_binary_element(anno, value, None, None::<[eaf::Tsl; 0]>)
        });

        self.expr_binary(anno, elems)
    }

    pub(crate) fn expr_binary_element(
        &self,
        span: impl IntoAnno,
        value: eaf::Expr<'arena>,
        size: Option<eaf::BinElemSize<'arena>>,
        tsl: Option<impl IntoIterator<Item = eaf::Tsl>>,
    ) -> eaf::BinElement<'arena, eaf::Expr<'arena>> {
        let anno = span.into_anno(self.source_map);
        let size = size.unwrap_or(eaf::BinElemSize::Default);
        let tsl = tsl
            .map(|tsl| eaf::BinElemTsl::Tsl(self.arena.alloc_from_iter(tsl)))
            .unwrap_or(eaf::BinElemTsl::Default);
        eaf::BinElement { anno, value: self.arena.alloc(value), size, tsl }
    }

    pub(crate) fn expr_binary(
        &self,
        span: impl IntoAnno,
        elements: impl IntoIterator<Item = eaf::BinElement<'arena, eaf::Expr<'arena>>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        // Flatten nested binaries if they have default settings.
        // This most often comes up with a + b + c, which translates
        // to `<< <<a/binary, b/binary>>/binary, c/binary>>`.
        // Flattening these helps erlc optimizations later.
        let elements =
            elements.into_iter().flat_map(|element| {
                let (nested, single) = match element {
                    eaf::BinElement {
                        anno: _,
                        value: &eaf::Expr::Bin(_, nested),
                        size: eaf::BinElemSize::Default,
                        tsl:
                            eaf::BinElemTsl::Tsl(
                                [eaf::Tsl::Binary | eaf::Tsl::Bitstring | eaf::Tsl::Bits],
                            ),
                    } => (nested, None),
                    _ => (&[][..], Some(element)),
                };

                nested.iter().copied().chain(single)
            });

        eaf::Expr::Bin(anno, self.arena.alloc_from_iter(elements))
    }

    pub(crate) fn expr_binary_op(
        &self,
        span: impl IntoAnno,
        op: eaf::BinaryOp,
        left: eaf::Expr<'arena>,
        right: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::BinaryOp(
            span.into_anno(self.source_map),
            op,
            self.arena.alloc(left),
            self.arena.alloc(right),
        )
    }

    pub(crate) fn expr_unary_op(
        &self,
        span: impl IntoAnno,
        op: eaf::UnaryOp,
        expr: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::UnaryOp(span.into_anno(self.source_map), op, self.arena.alloc(expr))
    }

    pub(crate) fn expr_var(&self, span: impl IntoAnno, name: Symbol) -> eaf::Expr<'arena> {
        eaf::Expr::Var(span.into_anno(self.source_map), name.into())
    }

    pub(crate) fn pat_var(&self, span: impl IntoAnno, name: Symbol) -> eaf::Pattern<'arena> {
        eaf::Pattern::Var(span.into_anno(self.source_map), name.into())
    }

    /// `Lhs = Rhs` pattern.
    pub(crate) fn pat_match(
        &self,
        span: impl IntoAnno,
        lhs: eaf::Pattern<'arena>,
        rhs: eaf::Pattern<'arena>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        eaf::Pattern::Match(anno, self.arena.alloc(lhs), self.arena.alloc(rhs))
    }

    pub(crate) fn pat_tuple(
        &self,
        span: impl IntoAnno,
        elements: impl IntoIterator<Item = eaf::Pattern<'arena>>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        let elements = self.arena.alloc_from_iter(elements);
        eaf::Pattern::Tuple(anno, elements)
    }

    pub(crate) fn pat_map(
        &self,
        span: impl IntoAnno,
        assocs: impl IntoIterator<Item = (eaf::Expr<'arena>, eaf::Pattern<'arena>)>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = assocs.into_iter().map(|(key, value)| {
            eaf::MapFieldExact(anno, self.arena.alloc(key), self.arena.alloc(value))
        });
        let assocs = self.arena.alloc_from_iter(iter);

        eaf::Pattern::Map(anno, assocs)
    }

    /// The empty list `[]`.
    pub(crate) fn pat_nil(&self, span: impl IntoAnno) -> eaf::Pattern<'arena> {
        eaf::Pattern::Nil { anno: span.into_anno(self.source_map) }
    }

    /// `[head | tail]`.
    pub(crate) fn pat_cons(
        &self,
        span: impl IntoAnno,
        head: eaf::Pattern<'arena>,
        tail: eaf::Pattern<'arena>,
    ) -> eaf::Pattern<'arena> {
        eaf::Pattern::Cons(
            span.into_anno(self.source_map),
            self.arena.alloc(head),
            self.arena.alloc(tail),
        )
    }

    pub(crate) fn pat_list(
        &self,
        span: impl IntoAnno,
        items: impl IntoIterator<Item = eaf::Pattern<'arena>, IntoIter: DoubleEndedIterator>,
        tail: Option<eaf::Pattern<'arena>>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);
        items.into_iter().rev().fold(tail.unwrap_or_else(|| self.pat_nil(anno)), |acc, item| {
            self.pat_cons(anno, item, acc)
        })
    }

    pub(crate) fn expr_remote_fun(
        &self,
        span: impl IntoAnno,
        module: Symbol,
        name: Symbol,
        arity: u32,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let module = self.expr_atom(anno, module);
        let name = self.expr_atom(anno, name);
        let arity = self.expr_int(anno, arity as u128);
        eaf::Expr::RemoteFun(
            anno,
            eaf::RemoteFunction(
                self.arena.alloc(module),
                self.arena.alloc(name),
                self.arena.alloc(arity),
            ),
        )
    }

    pub(crate) fn expr_local_fun(
        &self,
        span: impl IntoAnno,
        name: Symbol,
        arity: u32,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::LocalFun(
            span.into_anno(self.source_map),
            eaf::Function { name: name.into(), arity },
        )
    }

    pub(crate) fn expr_remote_call(
        &self,
        span: impl IntoAnno,
        module: eaf::Expr<'arena>,
        func: eaf::Expr<'arena>,
        args: impl IntoIterator<Item = eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let remote = eaf::Remote(anno, self.arena.alloc(module), self.arena.alloc(func));
        let args = self.arena.alloc_from_iter(args);
        eaf::Expr::RemoteCall(anno, remote, args)
    }

    /// A call to the `erlang:Function`.
    pub(crate) fn erlang_bif(
        &self,
        span: impl IntoAnno,
        function: Symbol,
        args: impl IntoIterator<Item = eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let module = self.expr_atom(anno, sym::erlang);
        self.expr_remote_call(anno, module, self.expr_atom(anno, function), args)
    }

    pub(crate) fn expr_local_call(
        &self,
        span: impl IntoAnno,
        func: eaf::Expr<'arena>,
        args: impl IntoIterator<Item = eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let args = self.arena.alloc_from_iter(args);
        eaf::Expr::LocalCall(anno, self.arena.alloc(func), args)
    }

    /// The empty list `[]`.
    pub(crate) fn expr_nil(&self, span: impl IntoAnno) -> eaf::Expr<'arena> {
        eaf::Expr::Nil { anno: span.into_anno(self.source_map) }
    }

    /// `[head | tail]`.
    pub(crate) fn expr_cons(
        &self,
        span: impl IntoAnno,
        head: eaf::Expr<'arena>,
        tail: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::Cons(
            span.into_anno(self.source_map),
            self.arena.alloc(head),
            self.arena.alloc(tail),
        )
    }

    pub(crate) fn expr_list(
        &self,
        span: impl IntoAnno,
        items: impl IntoIterator<Item = eaf::Expr<'arena>, IntoIter: DoubleEndedIterator>,
        tail: Option<eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        items.into_iter().rev().fold(tail.unwrap_or_else(|| self.expr_nil(anno)), |acc, item| {
            self.expr_cons(anno, item, acc)
        })
    }

    pub(crate) fn expr_tuple(
        &self,
        span: impl IntoAnno,
        elements: impl IntoIterator<Item = eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let elements = self.arena.alloc_from_iter(elements);
        eaf::Expr::Tuple(anno, elements)
    }

    pub(crate) fn expr_fun(
        &self,
        span: impl IntoAnno,
        clauses: impl IntoIterator<Item = eaf::Clause<'arena>>,
    ) -> eaf::Expr<'arena> {
        let clauses = self.arena.alloc_from_iter(clauses);
        eaf::Expr::ClausedFun(span.into_anno(self.source_map), eaf::Clauses { clauses })
    }

    pub(crate) fn expr_named_fun(
        &self,
        span: impl IntoAnno,
        name: Symbol,
        clauses: impl IntoIterator<Item = eaf::Clause<'arena>>,
    ) -> eaf::Expr<'arena> {
        let clauses = self.arena.alloc_from_iter(clauses);
        eaf::Expr::NamedFun(span.into_anno(self.source_map), name.into(), clauses)
    }

    pub(crate) fn expr_map(
        &self,
        span: impl IntoAnno,
        assocs: impl IntoIterator<Item = (eaf::Expr<'arena>, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = assocs.into_iter().map(|(key, value)| {
            eaf::MapFieldAssoc(anno, self.arena.alloc(key), self.arena.alloc(value))
        });
        let assocs = self.arena.alloc_from_iter(iter);

        eaf::Expr::MapCreate(anno, assocs)
    }

    pub(crate) fn expr_map_update_exact(
        &self,
        span: impl IntoAnno,
        base: eaf::Expr<'arena>,
        updates: impl IntoIterator<Item = (eaf::Expr<'arena>, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = updates.into_iter().map(|(key, value)| {
            eaf::MapField::MapFieldExact(anno, self.arena.alloc(key), self.arena.alloc(value))
        });
        let updates = self.arena.alloc_from_iter(iter);

        eaf::Expr::MapUpdate(anno, self.arena.alloc(base), updates)
    }

    pub(crate) fn expr_map_update_assoc(
        &self,
        span: impl IntoAnno,
        base: eaf::Expr<'arena>,
        updates: impl IntoIterator<Item = (eaf::Expr<'arena>, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = updates.into_iter().map(|(key, value)| {
            eaf::MapField::MapFieldAssoc(anno, self.arena.alloc(key), self.arena.alloc(value))
        });
        let updates = self.arena.alloc_from_iter(iter);

        eaf::Expr::MapUpdate(anno, self.arena.alloc(base), updates)
    }

    /// `Pattern = Rhs`.
    pub(crate) fn expr_match(
        &self,
        span: impl IntoAnno,
        pat: eaf::Pattern<'arena>,
        rhs: eaf::Expr<'arena>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::Match(
            span.into_anno(self.source_map),
            self.arena.alloc(pat),
            self.arena.alloc(rhs),
        )
    }

    pub(crate) fn expr_case(
        &self,
        span: impl IntoAnno,
        expr: eaf::Expr<'arena>,
        clauses: impl IntoIterator<Item = eaf::Clause<'arena>>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::Case(
            span.into_anno(self.source_map),
            self.arena.alloc(expr),
            self.arena.alloc_from_iter(clauses),
        )
    }

    pub(crate) fn expr_receive(
        &self,
        span: impl IntoAnno,
        clauses: impl IntoIterator<Item = eaf::Clause<'arena>>,
        after: Option<(eaf::Expr<'arena>, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        if let Some((timeout, body)) = after {
            eaf::Expr::ReceiveAfter(
                span.into_anno(self.source_map),
                self.arena.alloc_from_iter(clauses),
                self.arena.alloc(timeout),
                self.body(body),
            )
        } else {
            eaf::Expr::Receive(span.into_anno(self.source_map), self.arena.alloc_from_iter(clauses))
        }
    }

    pub(crate) fn expr_try(
        &self,
        span: impl IntoAnno,
        body: eaf::Expr<'arena>,
        catches: impl IntoIterator<Item = eaf::CatchClause<'arena>>,
        after: Option<eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        eaf::Expr::Try(self.arena.alloc(eaf::Try {
            anno: span.into_anno(self.source_map),
            body: self.body(body),
            of: &[],
            catch: self.arena.alloc_from_iter(catches),
            after: after.map_or(eaf::Body(&[]), |body| self.body(body)),
        }))
    }

    /// A block expression `begin ... end` over the given expressions.
    /// Directly blocks are inlined into this block. Unit tuples are dropped from non-tail position.
    /// If this block only has one expression, that expression is returned instead.
    pub(crate) fn expr_block(
        &self,
        span: impl IntoAnno,
        exprs: impl IntoIterator<Item = eaf::Expr<'arena>>,
    ) -> eaf::Expr<'arena> {
        let mut exprs: Vec<_> = exprs.into_iter().collect();

        exprs.flat_map_in_place(|expr| {
            let (many, one) = match expr {
                eaf::Expr::Block(_, body) => (body.0, None),
                _ => (&[][..], Some(expr)),
            };
            many.iter().copied().chain(one)
        });

        let mut left = exprs.len();
        exprs.flat_map_in_place(|expr| {
            left -= 1;
            if left > 0 && matches!(expr, eaf::Expr::Tuple(_, &[])) { None } else { Some(expr) }
        });

        if exprs.len() == 1 {
            return exprs[0];
        }

        let exprs = self.arena.alloc_from_iter(exprs);
        eaf::Expr::Block(span.into_anno(self.source_map), eaf::Body(exprs))
    }

    pub(crate) fn clause(
        &self,
        span: impl IntoAnno,
        patterns: impl IntoIterator<Item = eaf::Pattern<'arena>>,
        guards: impl IntoIterator<Item = eaf::Expr<'arena>>,
        body: eaf::Expr<'arena>,
    ) -> eaf::Clause<'arena> {
        let guards = eaf::Guard(self.arena.alloc_from_iter(guards));
        let guard_seq = if guards.0.is_empty() {
            eaf::GuardSeq(&[])
        } else {
            eaf::GuardSeq(self.arena.alloc_slice(&[guards]))
        };

        eaf::Clause {
            anno: span.into_anno(self.source_map),
            patterns: self.arena.alloc_from_iter(patterns),
            guards: guard_seq,
            body: self.body(body),
        }
    }

    pub(crate) fn catch_clause(
        &self,
        span: impl IntoAnno,
        class: eaf::ExceptionKind<'arena>,
        reason: eaf::Pattern<'arena>,
        stacktrace: Symbol,
        guards: impl IntoIterator<Item = eaf::Expr<'arena>>,
        body: eaf::Expr<'arena>,
    ) -> eaf::CatchClause<'arena> {
        let anno = span.into_anno(self.source_map);
        let guards = eaf::Guard(self.arena.alloc_from_iter(guards));
        let guard_seq = if guards.0.is_empty() {
            eaf::GuardSeq(&[])
        } else {
            eaf::GuardSeq(self.arena.alloc_slice(&[guards]))
        };
        eaf::CatchClause {
            anno,
            what: (eaf::CatchWhat(
                anno,
                (class, self.arena.alloc(reason), eaf::Var(anno, stacktrace.into())),
            ),),
            guards: guard_seq,
            body: self.body(body),
        }
    }

    pub(crate) fn exception_kind_var(
        &self,
        span: impl IntoAnno,
        name: Symbol,
    ) -> eaf::ExceptionKind<'arena> {
        eaf::ExceptionKind::Var(eaf::Var(span.into_anno(self.source_map), name.into()))
    }

    pub(crate) fn exception_kind_from_pattern(
        &self,
        pattern: eaf::Pattern<'arena>,
    ) -> Option<eaf::ExceptionKind<'arena>> {
        match pattern {
            eaf::Pattern::AtomicLiteral(literal) => {
                Some(eaf::ExceptionKind::AtomicLiteral(literal))
            }
            eaf::Pattern::Var(anno, name) => Some(eaf::ExceptionKind::Var(eaf::Var(anno, name))),
            _ => None,
        }
    }

    pub(crate) fn exception_kind_as_expr(
        &self,
        kind: eaf::ExceptionKind<'arena>,
    ) -> eaf::Expr<'arena> {
        match kind {
            eaf::ExceptionKind::AtomicLiteral(literal) => eaf::Expr::AtomicLiteral(literal),
            eaf::ExceptionKind::Var(eaf::Var(anno, name)) => eaf::Expr::Var(anno, name),
        }
    }

    pub(crate) fn file_attr(&self, span: impl IntoAnno, filename: &str) -> eaf::ModuleForm<'arena> {
        let anno = span.into_anno(self.source_map);
        let filename = self.charlist(filename);
        eaf::ModuleForm::FileAttr(anno, eaf::FileLine(filename, anno.line))
    }

    pub(crate) fn module_attr(&self, span: impl IntoAnno, name: Symbol) -> eaf::ModuleForm<'arena> {
        eaf::ModuleForm::ModuleAttr(span.into_anno(self.source_map), name.into())
    }

    pub(crate) fn wild_attr(
        &self,
        span: impl IntoAnno,
        name: Symbol,
        values: impl IntoIterator<Item = Symbol>,
    ) -> eaf::ModuleForm<'arena> {
        let iter = values.into_iter().map(Into::into);
        let values = self.arena.alloc_from_iter(iter);
        eaf::ModuleForm::WildAttr(span.into_anno(self.source_map), name.into(), values)
    }

    pub(crate) fn export_attr(
        &self,
        span: impl IntoAnno,
        funs: impl IntoIterator<Item = (Symbol, u32)>,
    ) -> eaf::ModuleForm<'arena> {
        let iter = funs.into_iter().map(|(name, arity)| eaf::NameArity(name.into(), arity));
        let funs = self.arena.alloc_from_iter(iter);
        eaf::ModuleForm::ExportAttr(span.into_anno(self.source_map), funs)
    }

    pub(crate) fn import_attr(
        &self,
        span: impl IntoAnno,
        module: Symbol,
        funs: impl IntoIterator<Item = (Symbol, u32)>,
    ) -> eaf::ModuleForm<'arena> {
        let funs = self.arena.alloc_from_iter(
            funs.into_iter().map(|(name, arity)| eaf::NameArity(name.into(), arity)),
        );
        eaf::ModuleForm::ImportAttr(
            span.into_anno(self.source_map),
            eaf::ImportModFuns(module.into(), funs),
        )
    }

    pub(crate) fn native_record_attr(
        &self,
        span: impl IntoAnno,
        name: Symbol,
        fields: impl IntoIterator<Item = eaf::RecordFieldDecl<'arena>>,
    ) -> eaf::ModuleForm<'arena> {
        let fields = self.arena.alloc_from_iter(fields);
        eaf::ModuleForm::NativeRecordAttr(
            span.into_anno(self.source_map),
            eaf::RecordDecl(name.into(), fields),
        )
    }

    pub(crate) fn record_field_decl(
        &self,
        span: impl IntoAnno,
        field_name: Ident,
        default: Option<eaf::Expr<'arena>>,
    ) -> eaf::RecordFieldDecl<'arena> {
        let name_atom = eaf::Atom(
            field_name.span.into_anno(self.source_map),
            field_name.name.unescaped().into(),
        );

        eaf::RecordFieldDecl::Untyped(eaf::RecordField(
            span.into_anno(self.source_map),
            name_atom,
            default.map(|e| &*self.arena.alloc(e)),
        ))
    }

    pub(crate) fn export_record_attr(
        &self,
        span: impl IntoAnno,
        records: impl IntoIterator<Item = Symbol>,
    ) -> eaf::ModuleForm<'arena> {
        let records = self.arena.alloc_from_iter(records.into_iter().map(Into::into));
        eaf::ModuleForm::ExportRecordAttr(span.into_anno(self.source_map), records)
    }

    pub(crate) fn expr_record_create(
        &self,
        span: impl IntoAnno,
        module: Option<Symbol>,
        name: Symbol,
        fields: impl IntoIterator<Item = (Ident, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = fields.into_iter().map(|(field, value)| {
            let anno = field.span.into_anno(self.source_map);
            let key = eaf::AtomOrVar::Atom(anno, field.name.unescaped().into());
            eaf::RecordField(anno, key, Some(self.arena.alloc(value)))
        });
        let fields = self.arena.alloc_from_iter(iter);

        let record_name = match module {
            None => eaf::RecordName::Local(name.into()),
            Some(module) => eaf::RecordName::Extern(module.into(), name.into()),
        };

        eaf::Expr::RecordCreate(anno, record_name, fields)
    }

    pub(crate) fn expr_record_field(
        &self,
        span: impl IntoAnno,
        subject: eaf::Expr<'arena>,
        module: Option<Symbol>,
        name: Symbol,
        field: Symbol,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);
        let record_name = match module {
            None => eaf::RecordName::Local(name.into()),
            Some(module) => eaf::RecordName::Extern(module.into(), name.into()),
        };

        eaf::Expr::RecordField(
            anno,
            self.arena.alloc(subject),
            record_name,
            eaf::Atom(anno, field.into()),
        )
    }

    pub(crate) fn expr_record_update(
        &self,
        span: impl IntoAnno,
        base: eaf::Expr<'arena>,
        module: Option<Symbol>,
        name: Symbol,
        fields: impl IntoIterator<Item = (Ident, eaf::Expr<'arena>)>,
    ) -> eaf::Expr<'arena> {
        let anno = span.into_anno(self.source_map);

        let base = self.arena.alloc(base);

        let iter = fields.into_iter().map(|(field, value)| {
            let anno = field.span.into_anno(self.source_map);
            let key = eaf::Atom(anno, field.name.unescaped().into());
            eaf::RecordField(anno, key, Some(self.arena.alloc(value)))
        });
        let fields = self.arena.alloc_from_iter(iter);

        let record_name = match module {
            None => eaf::RecordName::Local(name.into()),
            Some(module) => eaf::RecordName::Extern(module.into(), name.into()),
        };
        eaf::Expr::RecordUpdate(anno, base, record_name, fields)
    }

    pub(crate) fn pat_record(
        &self,
        span: impl IntoAnno,
        module: Option<Symbol>,
        name: Symbol,
        fields: impl IntoIterator<Item = (Ident, eaf::Pattern<'arena>)>,
    ) -> eaf::Pattern<'arena> {
        let anno = span.into_anno(self.source_map);

        let iter = fields.into_iter().map(|(field, value)| {
            let anno = field.span.into_anno(self.source_map);
            let key = eaf::AtomOrVar::Atom(anno, field.name.unescaped().into());
            eaf::RecordField(anno, key, Some(self.arena.alloc(value)))
        });
        let fields = self.arena.alloc_from_iter(iter);

        let record_name = match module {
            None => eaf::RecordName::Local(name.into()),
            Some(module) => eaf::RecordName::Extern(module.into(), name.into()),
        };
        eaf::Pattern::Record(anno, record_name, fields)
    }

    pub(crate) fn function(
        &self,
        span: impl IntoAnno,
        name: Symbol,
        arity: u32,
        clauses: impl IntoIterator<Item = eaf::Clause<'arena>>,
    ) -> eaf::ModuleForm<'arena> {
        let clauses = self.arena.alloc_from_iter(clauses);
        eaf::ModuleForm::Function(span.into_anno(self.source_map), name.into(), arity, clauses)
    }

    pub(crate) fn module(
        &self,
        forms: impl IntoIterator<Item = eaf::ModuleForm<'arena>>,
    ) -> eaf::Module<'arena> {
        let forms = self.arena.alloc_from_iter(forms);
        eaf::Module(forms)
    }

    pub(crate) fn expr_unit(&self, span: impl IntoAnno) -> eaf::Expr<'arena> {
        eaf::Expr::Tuple(span.into_anno(self.source_map), &[])
    }

    fn body(&self, expr: eaf::Expr<'arena>) -> eaf::Body<'arena> {
        match expr {
            eaf::Expr::Block(_, body) => body,
            other => eaf::Body(self.arena.alloc_slice(&[other])),
        }
    }
}
