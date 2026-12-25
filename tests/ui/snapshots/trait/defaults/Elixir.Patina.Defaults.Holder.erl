-file("tests/ui/src/trait/defaults.pt", 432).

-module('Elixir.Patina.Defaults.Holder').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Konst::$patina_const::K<defaults::Holder>'/1,
         'defaults::Konst::$patina_witness<defaults::Holder>'/0]).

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

'defaults::Konst::$patina_const::K<defaults::Holder>'(_witness_Konst@0_0) ->
    7.

'defaults::Konst::$patina_witness<defaults::Holder>'() ->
    {{fun 'Elixir.Patina.Defaults.Holder':'defaults::Konst::$patina_const::K<defaults::Holder>'/1},
     {},
     {}}.
