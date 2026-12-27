-file("tests/ui/src/pkg/foreign_impl.pt", 2).

-module('Elixir.Patina.ForeignImpl').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         blanket_generic_both/1,
         blanket_on_foreign_type/1,
         blanket_on_local_type/0,
         'core::convert::From<foreign_impl::LocalDegrees>::$patina_witness<temperatures::Celsius>'/0,
         'core::convert::From<foreign_impl::LocalDegrees>::from<temperatures::Celsius>'/2,
         fahrenheit_to_celsius/1,
         'foreign_impl::Size::$patina_witness<traits::Label>'/0,
         'foreign_impl::Size::size<traits::Label>'/2,
         kelvin_to_celsius/1,
         label_shout/0,
         label_show/0,
         label_size/0,
         label_whisper/0,
         local_to_celsius/1,
         rankine_to_celsius/1,
         'traits::Show::$patina_witness<foreign_impl::Local>'/0,
         'traits::Show::show<foreign_impl::Local>'/2]).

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

blanket_generic_both(_s@0_0) ->
    _witness_Show@1_0 =
        'Elixir.Patina.Traits':'traits::Show::$patina_witness<traits::Label>'(),
    _witnesses_where_Loud@2_0 = {_witness_Show@1_0},
    _witness_Loud@3_0 =
        'Elixir.Patina.Traits':'traits::Loud::$patina_witness<_>'(_witnesses_where_Loud@2_0),
    _witnesses_where_loud_generic@4_0 = {_witness_Loud@3_0},
    _witness_Show@5_0 =
        'traits::Show::$patina_witness<foreign_impl::Local>'(),
    _witnesses_where_Loud@6_0 = {_witness_Show@5_0},
    _witness_Loud@7_0 =
        'Elixir.Patina.Traits':'traits::Loud::$patina_witness<_>'(_witnesses_where_Loud@6_0),
    _witnesses_where_loud_generic@8_0 = {_witness_Loud@7_0},
    <<(loud_generic(_witnesses_where_loud_generic@4_0,
                    _s@0_0))/binary,
      (loud_generic(_witnesses_where_loud_generic@8_0,
                    'Elixir.Patina.ForeignImpl.Local'))/binary>>.

blanket_on_foreign_type(_s@0_0) ->
    _witness_Show@1_0 =
        'Elixir.Patina.Traits':'traits::Show::$patina_witness<traits::Label>'(),
    _witnesses_where_Loud@2_0 = {_witness_Show@1_0},
    _witness_Loud@3_0 =
        'Elixir.Patina.Traits':'traits::Loud::$patina_witness<_>'(_witnesses_where_Loud@2_0),
    'Elixir.Patina.Traits':'traits::Loud::loud<_>'(_witness_Loud@3_0,
                                                   _s@0_0).

blanket_on_local_type() ->
    _witness_Show@0_0 =
        'traits::Show::$patina_witness<foreign_impl::Local>'(),
    _witnesses_where_Loud@1_0 = {_witness_Show@0_0},
    _witness_Loud@2_0 =
        'Elixir.Patina.Traits':'traits::Loud::$patina_witness<_>'(_witnesses_where_Loud@1_0),
    'Elixir.Patina.Traits':'traits::Loud::loud<_>'(_witness_Loud@2_0,
                                                   'Elixir.Patina.ForeignImpl.Local').

'core::convert::From<foreign_impl::LocalDegrees>::$patina_witness<temperatures::Celsius>'() ->
    {{fun 'Elixir.Patina.ForeignImpl':'core::convert::From<foreign_impl::LocalDegrees>::from<temperatures::Celsius>'/2},
     {},
     {}}.

'core::convert::From<foreign_impl::LocalDegrees>::from<temperatures::Celsius>'(_witness_From@0_0,
                                                                               _d@1_0) ->
    _0@2_0 = _d@1_0,
    _0@2_0.

fahrenheit_to_celsius(_f@0_0) ->
    _witness_From@1_0 =
        'Elixir.Patina.Temperatures':'core::convert::From<temperatures::Fahrenheit>::$patina_witness<temperatures::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    'Elixir.Patina.Temperatures':to_celsius(_witnesses_where_to_celsius@2_0,
                                            _f@0_0).

'foreign_impl::Size::$patina_witness<traits::Label>'() ->
    {{fun 'Elixir.Patina.ForeignImpl':'foreign_impl::Size::size<traits::Label>'/2},
     {},
     {}}.

'foreign_impl::Size::size<traits::Label>'(_witness_Size@0_0,
                                          _self@1_0) ->
    5.

kelvin_to_celsius(_k@0_0) ->
    _witness_From@1_0 =
        'Elixir.Patina.MoreTemperatures':'core::convert::From<more_temperatures::Kelvin>::$patina_witness<temperatures::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    'Elixir.Patina.Temperatures':to_celsius(_witnesses_where_to_celsius@2_0,
                                            _k@0_0).

label_shout() ->
    _witness_Shout@0_0 =
        'Elixir.Patina.LabelShout':'label_shout::Shout::$patina_witness<traits::Label>'(),
    _witnesses_where_shout@1_0 = {_witness_Shout@0_0},
    'Elixir.Patina.LabelShout':shout(_witnesses_where_shout@1_0,
                                     <<"x"/utf8>>).

label_show() ->
    _witness_Show@0_0 =
        'Elixir.Patina.Traits':'traits::Show::$patina_witness<traits::Label>'(),
    'Elixir.Patina.Traits':'traits::Show::show<traits::Label>'(_witness_Show@0_0,
                                                               <<"shown"/utf8>>).

label_size() ->
    _witness_Size@0_0 =
        'foreign_impl::Size::$patina_witness<traits::Label>'(),
    _witnesses_where_size_of@1_0 = {_witness_Size@0_0},
    size_of(_witnesses_where_size_of@1_0, <<"abcde"/utf8>>).

label_whisper() ->
    _witness_Whisper@0_0 =
        'Elixir.Patina.LabelWhisper':'label_whisper::Whisper::$patina_witness<traits::Label>'(),
    _witnesses_where_whisper@1_0 = {_witness_Whisper@0_0},
    'Elixir.Patina.LabelWhisper':whisper(_witnesses_where_whisper@1_0,
                                         <<"x"/utf8>>).

local_to_celsius(_n@0_0) ->
    _witness_From@1_0 =
        'core::convert::From<foreign_impl::LocalDegrees>::$patina_witness<temperatures::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    'Elixir.Patina.Temperatures':to_celsius(_witnesses_where_to_celsius@2_0,
                                            _n@0_0).

loud_generic(_witnesses_where_loud_generic@0_0,
             _t@1_0) ->
    _witness_Loud@2_0 = erlang:element(1,
                                       _witnesses_where_loud_generic@0_0),
    _vtable_Loud@3_0 = erlang:element(1, _witness_Loud@2_0),
    _fn_Loud_loud@4_0 = erlang:element(1, _vtable_Loud@3_0),
    _fn_Loud_loud@4_0(_witness_Loud@2_0, _t@1_0).

rankine_to_celsius(_r@0_0) ->
    _witness_From@1_0 =
        'Elixir.Patina.MoreTemperatures':'core::convert::From<more_temperatures::Rankine>::$patina_witness<temperatures::Celsius>'(),
    _witnesses_where_to_celsius@2_0 = {_witness_From@1_0},
    'Elixir.Patina.Temperatures':to_celsius(_witnesses_where_to_celsius@2_0,
                                            _r@0_0).

size_of(_witnesses_where_size_of@0_0, _t@1_0) ->
    _witness_Size@2_0 = erlang:element(1,
                                       _witnesses_where_size_of@0_0),
    _vtable_Size@3_0 = erlang:element(1, _witness_Size@2_0),
    _fn_Size_size@4_0 = erlang:element(1, _vtable_Size@3_0),
    _fn_Size_size@4_0(_witness_Size@2_0, _t@1_0).

'traits::Show::$patina_witness<foreign_impl::Local>'() ->
    {{fun 'Elixir.Patina.ForeignImpl':'traits::Show::show<foreign_impl::Local>'/2},
     {},
     {}}.

'traits::Show::show<foreign_impl::Local>'(_witness_Show@0_0,
                                          _self@1_0) ->
    <<"local"/utf8>>.
