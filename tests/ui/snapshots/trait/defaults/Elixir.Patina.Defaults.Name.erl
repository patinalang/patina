-file("tests/ui/src/trait/defaults.pt", 259).

-module('Elixir.Patina.Defaults.Name').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Describe::describe<defaults::Name>'/2,
         'defaults::Describe::$patina_witness<defaults::Name>'/0]).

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

'defaults::Describe::describe<defaults::Name>'(_witness_Describe@0_0,
                                               _self@1_0) ->
    _self@1_0.

'defaults::Describe::$patina_witness<defaults::Name>'() ->
    {{fun 'Elixir.Patina.Defaults.Name':'defaults::Describe::describe<defaults::Name>'/2},
     {},
     {}}.
