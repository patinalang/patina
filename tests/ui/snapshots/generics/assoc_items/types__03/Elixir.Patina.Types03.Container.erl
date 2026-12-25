-file("tests/ui/src/generics/assoc_items/types__03.pt",
      4).

-module('Elixir.Patina.Types03.Container').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'types__03::Contains::$patina_type::A<types__03::Container>'/1,
         'types__03::Contains::$patina_type::B<types__03::Container>'/1,
         'types__03::Contains::contains<types__03::Container>'/4,
         'types__03::Contains::first<types__03::Container>'/2,
         'types__03::Contains::last<types__03::Container>'/2,
         'types__03::Contains::$patina_witness<types__03::Container>'/0]).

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

'types__03::Contains::$patina_type::A<types__03::Container>'(_witness_Contains@0_0) ->
    {}.

'types__03::Contains::$patina_type::B<types__03::Container>'(_witness_Contains@0_0) ->
    {}.

'types__03::Contains::contains<types__03::Container>'(_witness_Contains@0_0,
                                                      _self@1_0, _number_1@2_0,
                                                      _number_2@3_0) ->
    erlang:element(2, _self@1_0) =:= _number_1@2_0 andalso
        erlang:element(3, _self@1_0) =:= _number_2@3_0.

'types__03::Contains::first<types__03::Container>'(_witness_Contains@0_0,
                                                   _self@1_0) ->
    erlang:element(2, _self@1_0).

'types__03::Contains::last<types__03::Container>'(_witness_Contains@0_0,
                                                  _self@1_0) ->
    erlang:element(3, _self@1_0).

'types__03::Contains::$patina_witness<types__03::Container>'() ->
    {{fun 'Elixir.Patina.Types03.Container':'types__03::Contains::$patina_type::A<types__03::Container>'/1,
      fun 'Elixir.Patina.Types03.Container':'types__03::Contains::$patina_type::B<types__03::Container>'/1,
      fun 'Elixir.Patina.Types03.Container':'types__03::Contains::contains<types__03::Container>'/4,
      fun 'Elixir.Patina.Types03.Container':'types__03::Contains::first<types__03::Container>'/2,
      fun 'Elixir.Patina.Types03.Container':'types__03::Contains::last<types__03::Container>'/2},
     {},
     {}}.
