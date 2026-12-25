-file("tests/ui/src/fn/nested_fns.pt", 2).

-module('Elixir.Patina.NestedFns.$impl.Core.Int').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'nested_fns::Show::show<int>'/2,
         'nested_fns::Show::$patina_witness<int>'/0]).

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

'nested_fns::Show::show<int>'(_witness_Show@0_0,
                              _self@1_0) ->
    <<"int"/utf8>>.

'nested_fns::Show::$patina_witness<int>'() ->
    {{fun 'Elixir.Patina.NestedFns.$impl.Core.Int':'nested_fns::Show::show<int>'/2},
     {},
     {}}.
