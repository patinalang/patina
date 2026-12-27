-file("tests/ui/src/generics/witness/source_planning.pt",
      1).

-module('Elixir.Patina.SourcePlanning').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         associated_source/0,
         constructor_input/0,
         early_source/0,
         late_source/0,
         loop_source/1,
         'source_planning::Deep::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Deep::$patina_witness<source_planning::Wrapped<int>>'/0,
         'source_planning::Deep::deep'/2,
         'source_planning::Direct::$patina_witness<source_planning::Bounded<_>>'/1,
         'source_planning::Direct::$patina_witness<source_planning::Wrapped<_>>'/0,
         'source_planning::Direct::direct<source_planning::Bounded<_>>'/2,
         'source_planning::Direct::direct<source_planning::Wrapped<_>>'/2,
         'source_planning::Factory::$patina_type::Item<source_planning::Maker>'/1,
         'source_planning::Factory::$patina_witness<source_planning::Maker>'/0,
         'source_planning::Factory::item<source_planning::Maker>'/2,
         'source_planning::Middle::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Middle::$patina_witness<source_planning::Wrapped<int>>'/0,
         'source_planning::Middle::middle'/2,
         'source_planning::Value::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Value::$patina_witness<source_planning::Wrapped<_>>'/0,
         'source_planning::Value::value<source_planning::Bounded<int>>'/2,
         'source_planning::Value::value<source_planning::Wrapped<_>>'/2]).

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

associated(_witnesses_where_associated@0_0, _f@1_0) ->
    _witness_Factory@2_0 = erlang:element(1,
                                          _witnesses_where_associated@0_0),
    _vtable_Factory@3_0 = erlang:element(1,
                                         _witness_Factory@2_0),
    _fn_Factory_item@4_0 = erlang:element(2,
                                          _vtable_Factory@3_0),
    _type_Factory_Item@5_0 = erlang:element(1,
                                            _vtable_Factory@3_0),
    _where_Factory@6_0 =
        _type_Factory_Item@5_0(_witness_Factory@2_0),
    _witness_Value@7_0 = erlang:element(2,
                                        _where_Factory@6_0),
    _vtable_Value@8_0 = erlang:element(1,
                                       _witness_Value@7_0),
    _fn_Value_value@9_0 = erlang:element(1,
                                         _vtable_Value@8_0),
    _fn_Value_value@9_0(_witness_Value@7_0,
                        _fn_Factory_item@4_0(_witness_Factory@2_0, _f@1_0))
        +
        _fn_Value_value@9_0(_witness_Value@7_0,
                            _fn_Factory_item@4_0(_witness_Factory@2_0, _f@1_0)).

associated_source() ->
    _witness_Factory@0_0 =
        'source_planning::Factory::$patina_witness<source_planning::Maker>'(),
    _witnesses_where_associated@1_0 =
        {_witness_Factory@0_0},
    associated(_witnesses_where_associated@1_0,
               'Elixir.Patina.SourcePlanning.Maker').

bounded(_witnesses_where_bounded@0_0, _x@1_0) ->
    _witness_Deep@2_0 = erlang:element(1,
                                       _witnesses_where_bounded@0_0),
    _supertraits_Deep@3_0 = erlang:element(2,
                                           _witness_Deep@2_0),
    _witness_Middle@4_0 = erlang:element(1,
                                         _supertraits_Deep@3_0),
    _supertraits_Middle@5_0 = erlang:element(2,
                                             _witness_Middle@4_0),
    _witness_Value@6_0 = erlang:element(1,
                                        _supertraits_Middle@5_0),
    _vtable_Value@7_0 = erlang:element(1,
                                       _witness_Value@6_0),
    _fn_Value_value@8_0 = erlang:element(1,
                                         _vtable_Value@7_0),
    _witnesses_where_Direct@9_0 = {_witness_Value@6_0},
    _witness_Direct@10_0 =
        'source_planning::Direct::$patina_witness<source_planning::Bounded<_>>'(_witnesses_where_Direct@9_0),
    _element@11_0 = _fn_Value_value@8_0(_witness_Value@6_0,
                                        _x@1_0),
    _element@12_0 =
        'source_planning::Direct::direct<source_planning::Bounded<_>>'(_witness_Direct@10_0,
                                                                       _x@1_0),
    {_element@11_0, _element@12_0}.

constructor_input() ->
    _witness_Deep@0_0 =
        'source_planning::Deep::$patina_witness<source_planning::Bounded<int>>'(),
    _witnesses_where_bounded@1_0 = {_witness_Deep@0_0},
    bounded(_witnesses_where_bounded@1_0, 0).

early(_witnesses_where_early@0_0, _x@1_0) ->
    _witness_Direct@2_0 =
        'source_planning::Direct::$patina_witness<source_planning::Wrapped<_>>'(),
    _supertraits_Direct@3_0 = erlang:element(2,
                                             _witness_Direct@2_0),
    _witness_Value@4_0 = erlang:element(1,
                                        _supertraits_Direct@3_0),
    _vtable_Value@5_0 = erlang:element(1,
                                       _witness_Value@4_0),
    _fn_Value_value@6_0 = erlang:element(1,
                                         _vtable_Value@5_0),
    _direct@7_0 =
        'source_planning::Direct::direct<source_planning::Wrapped<_>>'(_witness_Direct@2_0,
                                                                       _x@1_0),
    _element@8_0 = _fn_Value_value@6_0(_witness_Value@4_0,
                                       _x@1_0),
    _element@9_0 = _fn_Value_value@6_0(_witness_Value@4_0,
                                       _x@1_0),
    {_element@8_0, _direct@7_0, _element@9_0}.

early_source() ->
    _witness_Deep@0_0 =
        'source_planning::Deep::$patina_witness<source_planning::Wrapped<int>>'(),
    _witnesses_where_early@1_0 = {_witness_Deep@0_0},
    early(_witnesses_where_early@1_0, 0).

late(_witnesses_where_late@0_0, _x@1_0) ->
    _witness_Direct@2_0 =
        'source_planning::Direct::$patina_witness<source_planning::Wrapped<_>>'(),
    _supertraits_Direct@3_0 = erlang:element(2,
                                             _witness_Direct@2_0),
    _witness_Value@4_0 = erlang:element(1,
                                        _supertraits_Direct@3_0),
    _vtable_Value@5_0 = erlang:element(1,
                                       _witness_Value@4_0),
    _fn_Value_value@6_0 = erlang:element(1,
                                         _vtable_Value@5_0),
    _first@7_0 = _fn_Value_value@6_0(_witness_Value@4_0,
                                     _x@1_0),
    _direct@8_0 =
        'source_planning::Direct::direct<source_planning::Wrapped<_>>'(_witness_Direct@2_0,
                                                                       _x@1_0),
    _element@9_0 = _fn_Value_value@6_0(_witness_Value@4_0,
                                       _x@1_0),
    {_first@7_0, _direct@8_0, _element@9_0}.

late_source() ->
    _witness_Deep@0_0 =
        'source_planning::Deep::$patina_witness<source_planning::Wrapped<int>>'(),
    _witnesses_where_late@1_0 = {_witness_Deep@0_0},
    late(_witnesses_where_late@1_0, 0).

'loop_late$patina_loop_0'(_i@9_0, _total@8_0, _n@2_0,
                          _fn_Value_value@7_0, _witness_Value@5_0, _x@1_0) ->
    case [] of
        {'$patina_label_0', _total@8_2} -> _total@8_2;
        _ ->
            case _i@9_0 < _n@2_0 of
                true ->
                    _total@8_1 = _total@8_0 +
                                     _fn_Value_value@7_0(_witness_Value@5_0,
                                                         _x@1_0),
                    _i@9_1 = _i@9_0 + 1,
                    {};
                _ ->
                    _branch_value@10_0 = begin
                                             '$patina_marker':jump('$patina_label_0',
                                                                   _total@8_0),
                                             []
                                         end,
                    _total@8_1 = _total@8_0,
                    _i@9_1 = _i@9_0,
                    _branch_value@10_0
            end,
            'loop_late$patina_loop_0'(_i@9_1,
                                      _total@8_1,
                                      _n@2_0,
                                      _fn_Value_value@7_0,
                                      _witness_Value@5_0,
                                      _x@1_0)
    end.

loop_late(_witnesses_where_loop_late@0_0, _x@1_0,
          _n@2_0) ->
    _witness_Direct@3_0 =
        'source_planning::Direct::$patina_witness<source_planning::Wrapped<_>>'(),
    _supertraits_Direct@4_0 = erlang:element(2,
                                             _witness_Direct@3_0),
    _witness_Value@5_0 = erlang:element(1,
                                        _supertraits_Direct@4_0),
    _vtable_Value@6_0 = erlang:element(1,
                                       _witness_Value@5_0),
    _fn_Value_value@7_0 = erlang:element(1,
                                         _vtable_Value@6_0),
    _total@8_0 = 0,
    _i@9_0 = 0,
    _total@8_1 = 'loop_late$patina_loop_0'(_i@9_0,
                                           _total@8_0,
                                           _n@2_0,
                                           _fn_Value_value@7_0,
                                           _witness_Value@5_0,
                                           _x@1_0),
    _total@8_1 +
        'source_planning::Direct::direct<source_planning::Wrapped<_>>'(_witness_Direct@3_0,
                                                                       _x@1_0).

loop_source(_n@0_0) ->
    _witness_Deep@1_0 =
        'source_planning::Deep::$patina_witness<source_planning::Wrapped<int>>'(),
    _witnesses_where_loop_late@2_0 = {_witness_Deep@1_0},
    loop_late(_witnesses_where_loop_late@2_0, 0, _n@0_0).

'source_planning::Deep::$patina_witness<source_planning::Bounded<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
         {},
         {}},
    _witness_Middle@1_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
         {_witness_Value@0_0},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Deep::deep'/2},
     {_witness_Middle@1_0},
     {}}.

'source_planning::Deep::$patina_witness<source_planning::Wrapped<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Wrapped<_>>'/2},
         {},
         {}},
    _witness_Middle@1_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
         {_witness_Value@0_0},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Deep::deep'/2},
     {_witness_Middle@1_0},
     {}}.

'source_planning::Deep::deep'(_witness_Deep@0_0,
                              _self@1_0) ->
    _supertraits_Deep@2_0 = erlang:element(2,
                                           _witness_Deep@0_0),
    _witness_Middle@3_0 = erlang:element(1,
                                         _supertraits_Deep@2_0),
    _vtable_Middle@4_0 = erlang:element(1,
                                        _witness_Middle@3_0),
    _fn_Middle_middle@5_0 = erlang:element(1,
                                           _vtable_Middle@4_0),
    _fn_Middle_middle@5_0(_witness_Middle@3_0, _self@1_0).

'source_planning::Direct::$patina_witness<source_planning::Bounded<_>>'(_witnesses_where_Direct@0_0) ->
    _witness_Value@1_0 = erlang:element(1,
                                        _witnesses_where_Direct@0_0),
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Direct::direct<source_planning::Bounded<_>>'/2},
     {_witness_Value@1_0},
     _witnesses_where_Direct@0_0}.

'source_planning::Direct::$patina_witness<source_planning::Wrapped<_>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Wrapped<_>>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Direct::direct<source_planning::Wrapped<_>>'/2},
     {_witness_Value@0_0},
     {}}.

'source_planning::Direct::direct<source_planning::Bounded<_>>'(_witness_Direct@0_0,
                                                               _self@1_0) ->
    _where_Direct@2_0 = erlang:element(3,
                                       _witness_Direct@0_0),
    _witness_Value@3_0 = erlang:element(1,
                                        _where_Direct@2_0),
    _vtable_Value@4_0 = erlang:element(1,
                                       _witness_Value@3_0),
    _fn_Value_value@5_0 = erlang:element(1,
                                         _vtable_Value@4_0),
    _fn_Value_value@5_0(_witness_Value@3_0, _self@1_0).

'source_planning::Direct::direct<source_planning::Wrapped<_>>'(_witness_Direct@0_0,
                                                               _self@1_0) ->
    20.

'source_planning::Factory::$patina_type::Item<source_planning::Maker>'(_witness_Factory@0_0) ->
    _witness_Value@1_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Wrapped<_>>'/2},
         {},
         {}},
    _witness_Middle@2_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
         {_witness_Value@1_0},
         {}},
    _witness_Deep@3_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Deep::deep'/2},
         {_witness_Middle@2_0},
         {}},
    {_witness_Deep@3_0, _witness_Value@1_0}.

'source_planning::Factory::$patina_witness<source_planning::Maker>'() ->
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Factory::$patina_type::Item<source_planning::Maker>'/1,
      fun 'Elixir.Patina.SourcePlanning':'source_planning::Factory::item<source_planning::Maker>'/2},
     {},
     {}}.

'source_planning::Factory::item<source_planning::Maker>'(_witness_Factory@0_0,
                                                         _self@1_0) ->
    0.

'source_planning::Middle::$patina_witness<source_planning::Bounded<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
     {_witness_Value@0_0},
     {}}.

'source_planning::Middle::$patina_witness<source_planning::Wrapped<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Wrapped<_>>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
     {_witness_Value@0_0},
     {}}.

'source_planning::Middle::middle'(_witness_Middle@0_0,
                                  _self@1_0) ->
    _supertraits_Middle@2_0 = erlang:element(2,
                                             _witness_Middle@0_0),
    _witness_Value@3_0 = erlang:element(1,
                                        _supertraits_Middle@2_0),
    _vtable_Value@4_0 = erlang:element(1,
                                       _witness_Value@3_0),
    _fn_Value_value@5_0 = erlang:element(1,
                                         _vtable_Value@4_0),
    _fn_Value_value@5_0(_witness_Value@3_0, _self@1_0).

'source_planning::Value::$patina_witness<source_planning::Bounded<int>>'() ->
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
     {},
     {}}.

'source_planning::Value::$patina_witness<source_planning::Wrapped<_>>'() ->
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Value::value<source_planning::Wrapped<_>>'/2},
     {},
     {}}.

'source_planning::Value::value<source_planning::Bounded<int>>'(_witness_Value@0_0,
                                                               _self@1_0) ->
    30.

'source_planning::Value::value<source_planning::Wrapped<_>>'(_witness_Value@0_0,
                                                             _self@1_0) ->
    10.
