-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      17).

-module('Elixir.Patina.ReprEnumShape.RecordFallback').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record(['Second']).

-export(['$patina_constructor__Second'/1,
         '__info__'/1]).

-record #'Second'{'0'}.

'$patina_constructor__Second'(_0@0_0) ->
    #'Second'{'0' = _0@0_0}.

'__info__'(functions) ->
    ordsets:subtract(lists:sort(module_info(exports)),
                     [{'__info__', 1}, {module_info, 0}, {module_info, 1}]);
'__info__'(macros) -> [];
'__info__'(struct) -> nil;
'__info__'(exports_md5) ->
    erlang:md5(erlang:term_to_binary({lists:sort(module_info(exports)),
                                      [],
                                      '__info__'(struct)},
                                     [deterministic]));
'__info__'(deprecated) -> [];
'__info__'(Key) -> module_info(Key).
