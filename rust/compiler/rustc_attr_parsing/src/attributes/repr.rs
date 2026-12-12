use rustc_hir::attrs::{ErlEnumShape, ErlEnumShapeKey, ErlTagStyle, ReprAttr, ReprAttrModifier};

use super::prelude::*;
use crate::session_diagnostics;

/// Parse #[repr(...)] forms.
///
/// Valid repr contents are Patina's BEAM representation hints, plus `int` for
/// enums with literal discriminants.
// FIXME(jdonszelmann): is a vec the right representation here even? isn't it just a struct?
pub(crate) struct ReprParser;

pub(crate) enum ReprItem {
    Repr(ReprAttr),
    Modifier(ReprAttrModifier),
}

impl CombineAttributeParser for ReprParser {
    type Item = (ReprItem, Span);
    const PATH: &[Symbol] = &[sym::repr];
    const CONVERT: ConvertFn<Self::Item> = |items, first_span| {
        let mut reprs = ThinVec::new();
        let mut modifiers = ThinVec::new();
        for (item, span) in items {
            match item {
                ReprItem::Repr(repr) => reprs.push((repr, span)),
                ReprItem::Modifier(modifier) => modifiers.push((modifier, span)),
            }
        }
        AttributeKind::Repr { reprs, modifiers, first_span }
    };
    // FIXME(jdonszelmann): never used
    const TEMPLATE: AttributeTemplate = template!(List: &[
        "Patina",
        "Elixir",
        "tagged",
        "atom",
        "transparent",
        "dynamic_wrap",
        "native_record",
        "tag = \"...\"",
        "tag_style = \"snake_case\"",
        "record_module = \"...\"",
        "unit = \"atom\"",
        "newtype = \"transparent/tagged\"",
        "multi = \"tagged\"",
        "all = \"tagged\"",
        "int",
    ]);

    fn extend(
        cx: &mut AcceptContext<'_, '_>,
        args: &ArgParser,
    ) -> impl IntoIterator<Item = Self::Item> {
        let mut reprs = Vec::new();

        let Some(list) = cx.expect_list(args, cx.attr_span) else {
            return reprs;
        };

        if list.is_empty() {
            let attr_span = cx.attr_span;
            cx.adcx().warn_empty_attribute(attr_span);
            return reprs;
        }

        for param in list.mixed() {
            if let Some(_) = param.lit() {
                cx.emit_err(session_diagnostics::ReprIdent { span: cx.attr_span });
                continue;
            }

            reprs.extend(
                param
                    .meta_item()
                    .and_then(|mi| parse_repr(cx, &mi))
                    .map(|repr| (repr, param.span())),
            );
        }

        reprs
    }

    //FIXME Still checked fully in `check_attr.rs`
    //This one is slightly more complicated because the allowed targets depend on the arguments
    const ALLOWED_TARGETS: AllowedTargets = AllowedTargets::AllowList(ALL_TARGETS);
}

fn parse_repr(cx: &mut AcceptContext<'_, '_>, param: &MetaItemParser) -> Option<ReprItem> {
    use ReprAttr::*;
    use ReprAttrModifier::*;

    let name = param.path().word().map(|ident| ident.name);

    let args = param.args();

    match (name, args) {
        (Some(sym::Patina), ArgParser::NoArgs) => Some(ReprItem::Repr(Patina)),
        (Some(sym::Elixir), ArgParser::NoArgs) => Some(ReprItem::Repr(Elixir)),
        (Some(sym::tagged), ArgParser::NoArgs) => Some(ReprItem::Repr(Tagged)),
        (Some(sym::atom), ArgParser::NoArgs) => Some(ReprItem::Repr(Atom)),
        (Some(sym::transparent), ArgParser::NoArgs) => Some(ReprItem::Repr(Transparent)),
        (Some(sym::dynamic_wrap), ArgParser::NoArgs) => Some(ReprItem::Modifier(DynamicWrap)),
        (Some(sym::native_record), ArgParser::NoArgs) => Some(ReprItem::Repr(NativeRecord)),
        (Some(sym::tag), ArgParser::NameValue(value)) => {
            repr_string_value(cx, value).map(|value| ReprItem::Modifier(Tag(value)))
        }
        (Some(sym::tag_style), ArgParser::NameValue(value)) => match repr_string_value(cx, value) {
            Some(sym::snake_case) => Some(ReprItem::Modifier(TagStyle(ErlTagStyle::SnakeCase))),
            Some(_) => {
                cx.emit_err(session_diagnostics::UnrecognizedReprHint { span: param.span() });
                None
            }
            None => None,
        },
        (Some(sym::record_module), ArgParser::NameValue(value)) => {
            repr_string_value(cx, value).map(|value| ReprItem::Modifier(RecordModule(value)))
        }
        (Some(sym::int), ArgParser::NoArgs) => Some(ReprItem::Repr(ReprInt)),
        (
            Some(name @ (sym::unit | sym::newtype | sym::multi | sym::all)),
            ArgParser::NameValue(value),
        ) => {
            let key = enum_shape_key(name);
            let value = repr_string_value(cx, value)?;
            let Some(shape) = parse_enum_shape(key, value.as_str()) else {
                cx.emit_err(session_diagnostics::InvalidEnumShape {
                    span: param.span(),
                    key: key.name(),
                    valid: enum_shape_values(key),
                });
                return None;
            };
            Some(ReprItem::Modifier(EnumShape(key, shape)))
        }
        (Some(name @ (sym::unit | sym::newtype | sym::multi | sym::all)), _) => {
            cx.emit_err(session_diagnostics::EnumShapeRequiresValue {
                span: param.span(),
                name,
                valid: enum_shape_values(enum_shape_key(name)),
            });
            None
        }

        (
            Some(
                name @ sym::Patina
                | name @ sym::Elixir
                | name @ sym::tagged
                | name @ sym::atom
                | name @ sym::transparent
                | name @ sym::dynamic_wrap
                | name @ sym::native_record
                | name @ sym::int,
            ),
            ArgParser::NameValue(_),
        ) => {
            cx.emit_err(session_diagnostics::InvalidReprHintNoValue { span: param.span(), name });
            None
        }
        (
            Some(
                name @ sym::Patina
                | name @ sym::Elixir
                | name @ sym::tagged
                | name @ sym::atom
                | name @ sym::transparent
                | name @ sym::dynamic_wrap
                | name @ sym::native_record
                | name @ sym::int,
            ),
            ArgParser::List(_),
        ) => {
            cx.emit_err(session_diagnostics::InvalidReprHintNoParen { span: param.span(), name });
            None
        }

        _ => {
            cx.emit_err(session_diagnostics::UnrecognizedReprHint { span: param.span() });
            None
        }
    }
}

fn enum_shape_key(name: Symbol) -> ErlEnumShapeKey {
    match name {
        sym::unit => ErlEnumShapeKey::Unit,
        sym::newtype => ErlEnumShapeKey::Newtype,
        sym::multi => ErlEnumShapeKey::Multi,
        _ => ErlEnumShapeKey::All,
    }
}

fn parse_enum_shape(key: ErlEnumShapeKey, value: &str) -> Option<ErlEnumShape> {
    fn shape_value(value: &str) -> Option<ReprAttr> {
        match value.trim() {
            "atom" => Some(ReprAttr::Atom),
            "tagged" => Some(ReprAttr::Tagged),
            "native_record" => Some(ReprAttr::NativeRecord),
            "transparent" => Some(ReprAttr::Transparent),
            _ => None,
        }
    }

    let (shape, transparent_fallback) = match value.split_once('/') {
        Some((shape, fallback)) => (shape_value(shape)?, Some(shape_value(fallback)?)),
        None => (shape_value(value)?, None),
    };

    use ReprAttr::*;
    match (key, shape, transparent_fallback) {
        (ErlEnumShapeKey::Unit, Atom | Tagged | NativeRecord, None)
        | (ErlEnumShapeKey::Newtype, Tagged | NativeRecord, None)
        | (ErlEnumShapeKey::Newtype, Transparent, None | Some(Tagged | NativeRecord))
        | (ErlEnumShapeKey::Multi, Tagged | NativeRecord, None)
        | (ErlEnumShapeKey::All, Atom | Tagged | NativeRecord | Transparent, None) => {
            Some(ErlEnumShape { shape, transparent_fallback })
        }

        _ => None,
    }
}

fn enum_shape_values(key: ErlEnumShapeKey) -> &'static str {
    match key {
        ErlEnumShapeKey::Unit => "`\"atom\"`, `\"tagged\"`, and `\"native_record\"`",
        ErlEnumShapeKey::Newtype => {
            "`\"transparent\"`, `\"transparent/tagged\"`, `\"transparent/native_record\"`, \
             `\"tagged\"`, and `\"native_record\"`"
        }
        ErlEnumShapeKey::Multi => "`\"tagged\"` and `\"native_record\"`",
        ErlEnumShapeKey::All => {
            "`\"atom\"`, `\"tagged\"`, `\"native_record\"`, and `\"transparent\"`"
        }
    }
}

fn repr_string_value(cx: &mut AcceptContext<'_, '_>, value: &NameValueParser) -> Option<Symbol> {
    let Some(value) = value.value_as_str() else {
        cx.adcx().expected_string_literal(value.value_span, Some(value.value_as_lit()));
        return None;
    };
    Some(value)
}
