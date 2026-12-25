-file("tests/ui/src/trait/defaults.pt", 9).

-module('Elixir.Patina.Defaults.Bell').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Tag::tag<defaults::Bell>'/2,
         'defaults::Tag::$patina_witness<defaults::Bell>'/0]).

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

'defaults::Tag::tag<defaults::Bell>'(_witness_Tag@0_0,
                                     _self@1_0) ->
    <<"a bell"/utf8>>.

'defaults::Tag::$patina_witness<defaults::Bell>'() ->
    {{fun 'Elixir.Patina.Defaults.Bell':'defaults::Tag::tag<defaults::Bell>'/2},
     {},
     {}}.
