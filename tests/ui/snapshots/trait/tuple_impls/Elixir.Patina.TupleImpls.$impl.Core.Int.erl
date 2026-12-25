-file("tests/ui/src/trait/tuple_impls.pt", 5).

-module('Elixir.Patina.TupleImpls.$impl.Core.Int').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'tuple_impls::Show::show<int>'/2,
         'tuple_impls::Show::$patina_witness<int>'/0]).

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

'tuple_impls::Show::show<int>'(_witness_Show@0_0,
                               _self@1_0) ->
    <<"i"/utf8>>.

'tuple_impls::Show::$patina_witness<int>'() ->
    {{fun 'Elixir.Patina.TupleImpls.$impl.Core.Int':'tuple_impls::Show::show<int>'/2},
     {},
     {}}.
