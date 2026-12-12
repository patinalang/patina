-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      50).

-module('Elixir.Patina.ReprEnumShape.AllRecords').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record(['Unit', 'Value']).

-export(['$patina_constructor__Unit'/0,
         '$patina_constructor__Value'/1]).

-record #'Unit'{}.

'$patina_constructor__Unit'() -> #'Unit'{}.

-record #'Value'{'0'}.

'$patina_constructor__Value'(_0@0_0) ->
    #'Value'{'0' = _0@0_0}.
