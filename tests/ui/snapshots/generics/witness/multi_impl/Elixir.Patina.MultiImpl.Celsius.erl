-file("tests/ui/src/generics/witness/multi_impl.pt", 3).

-module('Elixir.Patina.MultiImpl.Celsius').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'/2,
         'core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>'/0,
         'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'/2,
         'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'/0]).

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

'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'(_witness_From@0_0,
                                                                         _f@1_0) ->
    _0@2_0 = (_f@1_0 - 32) * 5 div 9,
    _0@2_0.

'core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>'() ->
    {{fun 'Elixir.Patina.MultiImpl.Celsius':'core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>'/2},
     {},
     {}}.

'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'(_witness_From@0_0,
                                                                     _k@1_0) ->
    _0@2_0 = _k@1_0 - 273,
    _0@2_0.

'core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>'() ->
    {{fun 'Elixir.Patina.MultiImpl.Celsius':'core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>'/2},
     {},
     {}}.
