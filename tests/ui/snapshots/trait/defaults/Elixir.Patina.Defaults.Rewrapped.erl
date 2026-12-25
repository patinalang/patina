-file("tests/ui/src/trait/defaults.pt", 294).

-module('Elixir.Patina.Defaults.Rewrapped').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Container::$patina_type::Item<defaults::Rewrapped>'/1,
         'defaults::Container::get<defaults::Rewrapped>'/2,
         'defaults::Container::$patina_witness<defaults::Rewrapped>'/0]).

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

'defaults::Container::$patina_type::Item<defaults::Rewrapped>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Rewrapped>'(_witness_Container@0_0,
                                                _self@1_0) ->
    _witness_Container@2_0 =
        'Elixir.Patina.Defaults.Boxed':'defaults::Container::$patina_witness<defaults::Boxed>'(),
    'Elixir.Patina.Defaults.Boxed':'defaults::Container::get<defaults::Boxed>'(_witness_Container@2_0,
                                                                               _self@1_0).

'defaults::Container::$patina_witness<defaults::Rewrapped>'() ->
    {{fun 'Elixir.Patina.Defaults.Rewrapped':'defaults::Container::$patina_type::Item<defaults::Rewrapped>'/1,
      fun 'Elixir.Patina.Defaults.Rewrapped':'defaults::Container::get<defaults::Rewrapped>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     {}}.
