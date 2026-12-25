-file("tests/ui/src/trait/defaults.pt", 284).

-module('Elixir.Patina.Defaults.Wrapped').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'/1,
         'defaults::Container::get<defaults::Wrapped<_>>'/2,
         'defaults::Container::$patina_witness<defaults::Wrapped<_>>'/1]).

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

'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Wrapped<_>>'(_witness_Container@0_0,
                                                 _self@1_0) ->
    _self@1_0.

'defaults::Container::$patina_witness<defaults::Wrapped<_>>'(_witnesses_where_Container@0_0) ->
    {{fun 'Elixir.Patina.Defaults.Wrapped':'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'/1,
      fun 'Elixir.Patina.Defaults.Wrapped':'defaults::Container::get<defaults::Wrapped<_>>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     _witnesses_where_Container@0_0}.
