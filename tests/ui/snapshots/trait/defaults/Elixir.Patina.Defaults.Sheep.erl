-file("tests/ui/src/trait/defaults.pt", 1).

-module('Elixir.Patina.Defaults.Sheep').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, calls_defaults/1]).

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

calls_defaults(_self@0_0) ->
    _witness_Animal@1_0 =
        'Elixir.Patina.Defaults':'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    _element@2_0 =
        'Elixir.Patina.Defaults':'defaults::Animal::calls_required'(_witness_Animal@1_0,
                                                                    _self@0_0),
    _element@3_0 =
        'Elixir.Patina.Defaults':'defaults::Animal::whisper'(_witness_Animal@1_0,
                                                             _self@0_0),
    {_element@2_0, _element@3_0}.
