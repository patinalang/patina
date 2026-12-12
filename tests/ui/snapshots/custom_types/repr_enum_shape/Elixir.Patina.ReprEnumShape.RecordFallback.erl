-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      17).

-module('Elixir.Patina.ReprEnumShape.RecordFallback').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record(['Second']).

-export(['$patina_constructor__Second'/1]).

-record #'Second'{'0'}.

'$patina_constructor__Second'(_0@0_0) ->
    #'Second'{'0' = _0@0_0}.
