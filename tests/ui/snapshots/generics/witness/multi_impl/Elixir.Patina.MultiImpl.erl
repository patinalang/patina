-file("tests/ui/src/generics/witness/multi_impl.pt", 3).

-module('Elixir.Patina.MultiImpl').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>'/0,
         'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'/2,
         'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'/0,
         'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'/2,
         from_fahrenheit/1,
         from_kelvin/1,
         from_kelvin_static/1]).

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

'core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>'() ->
    {{fun 'Elixir.Patina.MultiImpl':'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'/2},
     {},
     {}}.

'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'(_witness_From@0_0,
                                                                         _f@1_0) ->
    _0@2_0 = (_f@1_0 - 32) * 5 div 9,
    _0@2_0.

'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'() ->
    {{fun 'Elixir.Patina.MultiImpl':'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'/2},
     {},
     {}}.

'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'(_witness_From@0_0,
                                                                     _k@1_0) ->
    _0@2_0 = _k@1_0 - 273,
    _0@2_0.

from_fahrenheit(_f@0_0) ->
    _witness_From@1_0 =
        'core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    to_celsius(_witnesses_where_to_celsius@2_0, _f@0_0).

from_kelvin(_k@0_0) ->
    _witness_From@1_0 =
        'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    to_celsius(_witnesses_where_to_celsius@2_0, _k@0_0).

from_kelvin_static(_k@0_0) ->
    _witness_From@1_0 =
        'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'(),
    'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'(_witness_From@1_0,
                                                                         _k@0_0).

to_celsius(_witnesses_where_to_celsius@0_0, _t@1_0) ->
    _witness_From@2_0 = erlang:element(1,
                                       _witnesses_where_to_celsius@0_0),
    _vtable_From@3_0 = erlang:element(1, _witness_From@2_0),
    _fn_From_from@4_0 = erlang:element(1, _vtable_From@3_0),
    _fn_From_from@4_0(_witness_From@2_0, _t@1_0).
