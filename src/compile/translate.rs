mod adts;
mod binary_pattern;
mod body;
mod elixir_compat;
mod loops;
mod scopes;

use std::path::PathBuf;

use body::BodyCx;
use rustc_arena::DroplessArena;
use rustc_data_structures::smallvec::{SmallVec, smallvec};
use rustc_hir::FieldDef;
use rustc_hir::def::DefKind;
use rustc_hir::def_id::{LocalDefId, LocalModDefId};
use rustc_middle::bug;
use rustc_middle::erl::{ErlFnSource, ErlModuleId};
use rustc_middle::ty::{self, TyCtxt};
use rustc_span::{FileName, RemapPathScopeComponents, Span, Symbol, sym};
use scopes::Scopes;

use crate::compile::eaf_builder::EafBuilder;
use crate::erlang::abstract_format as eaf;

#[macro_export]
macro_rules! span_fatal {
    ($tcx:expr, $span:expr, $($arg:tt)*) => {
        $tcx.sess.dcx().span_fatal($span, format!($($arg)*))
    };
}

#[macro_export]
macro_rules! not_implemented {
    ($tcx:expr, $span:expr, $name:literal, $kind:expr) => {
        span_fatal!($tcx, $span, "{} not yet implemented: {:?}", $name, $kind)
    };
    ($tcx:expr, $span:expr, $name:literal) => {
        span_fatal!($tcx, $span, "{} not yet implemented", $name)
    };
}

struct ModuleParts<'arena> {
    functions: Vec<Function<'arena>>,
    records: Vec<eaf::ModuleForm<'arena>>,
    record_exports: SmallVec<[Symbol; 8]>,
    struct_info: eaf::Expr<'arena>,
}

pub(crate) struct Function<'arena> {
    span: Span,
    name: Symbol,
    clauses: SmallVec<[eaf::Clause<'arena>; 1]>,
    exported: bool,
    // Later passes need loop helpers before their caller, innermost first.
    lifted: Vec<Function<'arena>>,
}

impl Function<'_> {
    fn arity(&self) -> u32 {
        self.clauses[0].patterns.len() as u32
    }
}

impl IntoIterator for Function<'_> {
    type Item = Self;
    type IntoIter = std::iter::Chain<std::vec::IntoIter<Self>, std::iter::Once<Self>>;

    fn into_iter(mut self) -> Self::IntoIter {
        let lifted = std::mem::take(&mut self.lifted);
        lifted.into_iter().chain(std::iter::once(self))
    }
}

pub(super) struct Translator<'tcx, 'arena> {
    tcx: TyCtxt<'tcx>,
    afb: EafBuilder<'tcx, 'arena>,
}

impl<'tcx: 'arena, 'arena> Translator<'tcx, 'arena> {
    pub fn new(tcx: TyCtxt<'tcx>, arena: &'arena DroplessArena) -> Translator<'tcx, 'arena> {
        Translator { tcx, afb: EafBuilder::new(tcx.sess.source_map(), arena) }
    }

    pub fn translate(&self, module_id: ErlModuleId) -> eaf::Module<'arena> {
        let tcx = self.tcx;
        let sources = tcx.erl_beam_module_fns(module_id);
        let mod_name = tcx.erl_module_name(module_id);

        let span = match module_id {
            ErlModuleId::Mod(id) => {
                let (module, _, _) =
                    tcx.hir_get_module(LocalModDefId::new_unchecked(id.expect_local()));
                module.spans.inner_span
            }
            ErlModuleId::Adt(id) => tcx.hir_expect_item(id.expect_local()).span,
            ErlModuleId::Prim(_) => match sources {
                [ErlFnSource::Item(id), ..] => tcx.def_span(*id),
                _ => bug!("expected a method in primitive module {module_id:?}"),
            },
            ErlModuleId::Extern(_) => bug!("local Erlang module {module_id:?} is extern"),
        };

        let mut parts = self.module_parts(span);

        for &source in sources {
            match source {
                ErlFnSource::Item(def_id) => self.translate_item(&mut parts, module_id, def_id),
                ErlFnSource::WitnessConstructor(impl_id) => self.translate_callable(
                    &mut parts,
                    impl_id,
                    tcx.erl_impl_member_name(impl_id.to_def_id(), "$patina_witness"),
                    self.impl_self_ty_span(impl_id),
                    true,
                ),
                ErlFnSource::ElixirStructFns(def_id) => {
                    self.push_elixir_struct_fns(&mut parts, span, mod_name, def_id);
                }
                ErlFnSource::NativeRecordConstructor(variant_id) => {
                    self.push_native_record_constructor(&mut parts, span, variant_id);
                }
            }
        }

        self.assemble_module(span, mod_name, parts)
    }

    fn assemble_module(
        &self,
        span: Span,
        mod_name: Symbol,
        mut parts: ModuleParts<'arena>,
    ) -> eaf::Module<'arena> {
        let info = elixir_compat::info_function(&self.afb, span, parts.struct_info);
        parts.functions.push(info);
        parts.functions.sort_unstable_by(|a, b| {
            (a.name.as_str(), a.arity()).cmp(&(b.name.as_str(), b.arity()))
        });

        let file = self.file_path(span);
        let file_attr = self.afb.file_attr(span, &file.to_string_lossy());
        let module_attr = self.afb.module_attr(span, mod_name);
        let compile_attr = self.afb.wild_attr(span, sym::compile, [sym::no_auto_import]);
        let record_export_attr = self.afb.export_record_attr(span, parts.record_exports);
        let exports = parts.functions.iter().filter(|f| f.exported).map(|f| (f.name, f.arity()));
        let export_attr = self.afb.export_attr(span, exports);

        // Workaround for https://github.com/erlang/otp/issues/11587 :
        // `erlang:is_record/3` cannot be used in guards if it's not imported.
        let import_attr = self.afb.import_attr(span, sym::erlang, [(sym::is_record, 3)]);

        let mut forms = vec![
            file_attr,
            module_attr,
            compile_attr,
            import_attr,
            record_export_attr,
            export_attr,
        ];
        forms.extend(parts.records);
        let mut last_file = file;
        for function in parts.functions.into_iter().flatten() {
            let span = function.span;
            // If the function is in a different file than the previous, push a `-file` attribute
            // as well.
            let file = self.file_path(span);
            if file != last_file {
                forms.push(self.afb.file_attr(span, &file.to_string_lossy()));
                last_file = file;
            }
            forms.push(self.afb.function(span, function.name, function.arity(), function.clauses));
        }
        self.afb.module(forms)
    }

    fn module_parts(&self, span: Span) -> ModuleParts<'arena> {
        ModuleParts {
            functions: Vec::new(),
            records: Vec::new(),
            record_exports: SmallVec::new(),
            struct_info: self.afb.expr_atom(span, sym::nil),
        }
    }

    /// The file that contains the outermost macro call site of `span`.
    fn file_path(&self, span: Span) -> PathBuf {
        let span = span.source_callsite();
        match self.tcx.sess.source_map().span_to_filename(span) {
            FileName::Real(name) => name.path(RemapPathScopeComponents::DEBUGINFO).to_owned(),
            _ => span_fatal!(self.tcx, span, "no filename found"),
        }
    }

    fn translate_callable(
        &self,
        parts: &mut ModuleParts<'arena>,
        owner: LocalDefId,
        name: Symbol,
        span: Span,
        exported: bool,
    ) {
        let etir = self.tcx.etir_body(owner);
        let mut scopes = Scopes::new();
        let mut cx = BodyCx::new(self, owner.to_def_id(), etir, &mut scopes, name);
        let translated = cx.translate_body_with_params(&etir.params, etir.value);

        let clause = self.afb.clause(span, translated.params, None, translated.value);
        parts.functions.push(Function {
            span,
            name,
            clauses: smallvec![clause],
            exported,
            lifted: cx.lifted,
        });
    }

    fn translate_item(
        &self,
        parts: &mut ModuleParts<'arena>,
        module_id: ErlModuleId,
        def_id: LocalDefId,
    ) {
        let tcx = self.tcx;

        // A function starts at its signature; any other item starts at its definition.
        let span = match tcx.hir_node_by_def_id(def_id).fn_sig() {
            Some(sig) => sig.span,
            None => tcx.def_span(def_id),
        };

        let exported = tcx.is_erl_exported_fn(module_id, def_id.to_def_id());
        self.translate_callable(parts, def_id, tcx.erl_fn_name(def_id), span, exported);
    }

    fn push_elixir_struct_fns(
        &self,
        parts: &mut ModuleParts<'arena>,
        span: Span,
        mod_name: Symbol,
        def_id: LocalDefId,
    ) {
        let fields = self.erl_runtime_hir_fields(self.tcx.adt_def(def_id).non_enum_variant());
        parts.functions.push(elixir_compat::struct0_function(&self.afb, span, mod_name, &fields));
        parts.functions.push(elixir_compat::struct1_function(&self.afb, span));
        parts.struct_info = elixir_compat::struct_info(&self.afb, span, &fields);
    }

    /// Declares a native record and emits its exported constructor:
    /// `'$patina_constructor__Tag'(F_1, ..., F_k) -> #'Tag'{f_1 = F_1, ..., f_k = F_k}`.
    fn push_native_record_constructor(
        &self,
        parts: &mut ModuleParts<'arena>,
        span: Span,
        variant_id: LocalDefId,
    ) {
        let tcx = self.tcx;
        let repr = tcx.erl_variant_repr(variant_id.to_def_id());
        if let Some((_, span)) = tcx.find_erl_record_module_attr(variant_id.to_def_id()) {
            not_implemented!(tcx, span, "`record_module` attribute", repr.kind);
        }

        let (adt_id, constructor_span) = match tcx.def_kind(variant_id) {
            DefKind::Struct => (variant_id, span),
            DefKind::Variant => (
                tcx.local_parent(variant_id),
                tcx.hir_node_by_def_id(variant_id).expect_variant().span,
            ),
            kind => bug!("native record for a {kind:?}"),
        };

        let variant = tcx.adt_def(adt_id).variant_with_id(variant_id.to_def_id());
        let fields = self.erl_runtime_hir_fields(variant);
        let field_decls =
            fields.iter().map(|field| self.afb.record_field_decl(field.span, field.ident, None));

        parts.records.push(self.afb.native_record_attr(span, repr.tag, field_decls));
        parts.record_exports.push(repr.tag);

        let mut scopes = Scopes::new();

        let vars = fields
            .iter()
            .map(|&field| (field, scopes.fresh_var(field.ident.name).erl_name))
            .collect::<SmallVec<[_; 4]>>();

        let params = vars.iter().map(|&(field, var)| self.afb.pat_var(field.span, var));
        let record = self.afb.expr_record_create(
            constructor_span,
            None,
            repr.tag,
            vars.iter().map(|&(field, var)| (field.ident, self.afb.expr_var(field.span, var))),
        );

        parts.functions.push(Function {
            span: constructor_span,
            name: record_constructor_name(repr.tag),
            clauses: smallvec![self.afb.clause(constructor_span, params, None, record)],
            exported: true,
            lifted: Vec::new(),
        });
    }

    fn erl_runtime_hir_fields(
        &self,
        variant: &ty::VariantDef,
    ) -> SmallVec<[&'tcx FieldDef<'tcx>; 8]> {
        self.tcx
            .erl_runtime_fields(variant)
            .map(|(_, field)| self.tcx.hir_node_by_def_id(field.did.expect_local()).expect_field())
            .collect()
    }

    fn impl_self_ty_span(&self, impl_def_id: LocalDefId) -> Span {
        self.tcx.hir_expect_item(impl_def_id).expect_impl().self_ty.span
    }
}

fn record_constructor_name(tag: Symbol) -> Symbol {
    Symbol::intern(&format!("$patina_constructor__{tag}"))
}

/// Provider for [`TyCtxt::erl_module_eaf`].
pub(super) fn erl_module_eaf(tcx: TyCtxt<'_>, module_id: ErlModuleId) -> Vec<u8> {
    let arena = DroplessArena::default();
    let module = Translator::new(tcx, &arena).translate(module_id);
    crate::erlang::to_bytes(&module).unwrap_or_else(|e| {
        tcx.dcx().fatal(format!("failed to serialize module {module_id:?}: {e}"));
    })
}
