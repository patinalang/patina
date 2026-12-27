-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      50).

-module('Elixir.Patina.ReprEnumShape.AllRecords').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record(['Unit', 'Value']).

-export(['$patina_constructor__Unit'/0,
         '$patina_constructor__Value'/1,
         '__info__'/1]).

-record #'Unit'{}.

-record #'Value'{'0'}.

'$patina_constructor__Unit'() -> #'Unit'{}.

'$patina_constructor__Value'(_0@0_0) ->
    #'Value'{'0' = _0@0_0}.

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
