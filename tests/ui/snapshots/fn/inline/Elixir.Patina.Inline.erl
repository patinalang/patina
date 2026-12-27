-file("tests/ui/src/fn/inline.pt", 1).

-module('Elixir.Patina.Inline').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         add/2,
         area_plus_one/2,
         binds_const_once_for_all_copies/0,
         binds_pattern_param/0,
         call_through_fn_item_inlines/0,
         copy_builds_witness_for_generic_call/0,
         copy_calls_impl_method_statically/0,
         copy_inlines_resolved_trait_method/0,
         countdown/1,
         exports_helpers_of_inline_fns/0,
         fn_item_value_stays_reference/0,
         generic_caller_dispatches_through_witness/0,
         'inline::Shape::$patina_witness<inline::Circle>'/0,
         'inline::Shape::$patina_witness<inline::Square>'/0,
         'inline::Shape::area<inline::Circle>'/2,
         'inline::Shape::area<inline::Square>'/2,
         'inline::Shape::double_area'/2,
         inlines_closure/0,
         inlines_default_method/0,
         inlines_each_call_separately/0,
         inlines_free_fn/0,
         inlines_impl_method/0,
         inlines_inherent_method/0,
         inlines_loop/0,
         inlines_nested_inline_calls/0,
         recursion_inlines_once/0,
         return_leaves_only_the_copy/1]).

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

add(_a@0_0, _b@1_0) -> _a@0_0 + _b@1_0.

add_twice(_a@0_0, _b@1_0) ->
    _a@4_0 = begin
                 _a@2_0 = _a@0_0, _b@3_0 = _b@1_0, _a@2_0 + _b@3_0
             end,
    _b@5_0 = _b@1_0,
    _a@4_0 + _b@5_0.

adder(_n@0_0) -> fun (_x@1_0) -> _x@1_0 + _n@0_0 end.

area_of(_witnesses_where_area_of@0_0, _shape@1_0) ->
    _witness_Shape@2_0 = erlang:element(1,
                                        _witnesses_where_area_of@0_0),
    _vtable_Shape@3_0 = erlang:element(1,
                                       _witness_Shape@2_0),
    _fn_Shape_area@4_0 = erlang:element(1,
                                        _vtable_Shape@3_0),
    _fn_Shape_area@4_0(_witness_Shape@2_0, _shape@1_0).

area_plus_one(_witnesses_where_area_plus_one@0_0,
              _shape@1_0) ->
    _witness_Shape@2_0 = erlang:element(1,
                                        _witnesses_where_area_plus_one@0_0),
    _vtable_Shape@3_0 = erlang:element(1,
                                       _witness_Shape@2_0),
    _fn_Shape_area@4_0 = erlang:element(1,
                                        _vtable_Shape@3_0),
    _fn_Shape_area@4_0(_witness_Shape@2_0, _shape@1_0) + 1.

binds_const_once_for_all_copies() ->
    _const_LIMIT@0_0 = 2 + 3,
    begin _x@1_0 = 1, _x@1_0 + _const_LIMIT@0_0 end +
        begin _x@2_0 = 2, _x@2_0 + _const_LIMIT@0_0 end
        + _const_LIMIT@0_0.

binds_pattern_param() ->
    {_a@0_0, _b@1_0} = {1, 2},
    {_b@1_0, _a@0_0}.

call_through_fn_item_inlines() ->
    _f@0_0 = fun add/2,
    _a@1_0 = 5,
    _b@2_0 = 6,
    _a@1_0 + _b@2_0.

clamp(_x@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@1_0} -> _jump_value@1_0;
        _ ->
            case _x@0_0 > 10 of
                true ->
                    '$patina_marker':jump('$patina_label_0', 10),
                    [];
                _ -> {}
            end,
            _x@0_0
    end.

copy_builds_witness_for_generic_call() ->
    _witness_Shape@0_0 =
        'inline::Shape::$patina_witness<inline::Square>'(),
    _witnesses_where_area_plus_one@1_0 =
        {_witness_Shape@0_0},
    _shape@2_0 = 2,
    area_plus_one(_witnesses_where_area_plus_one@1_0,
                  _shape@2_0)
        * 2.

copy_calls_impl_method_statically() ->
    _witness_Shape@0_0 =
        'inline::Shape::$patina_witness<inline::Circle>'(),
    _self@1_0 = 1,
    'inline::Shape::area<inline::Circle>'(_witness_Shape@0_0,
                                          _self@1_0)
        * 2.

copy_inlines_resolved_trait_method() ->
    _shape@0_0 = 4,
    _self@1_0 = _shape@0_0,
    _self@1_0 * _self@1_0.

countdown(_n@0_0) ->
    case _n@0_0 =:= 0 of
        true -> 0;
        _ -> countdown(_n@0_0 - 1) + 1
    end.

exports_helpers_of_inline_fns() ->
    _x@0_0 = 4,
    'Elixir.Patina.Inline.Helpers':secret(_x@0_0).

fn_item_value_stays_reference() -> fun add/2.

generic_caller(_witnesses_where_generic_caller@0_0,
               _shape@1_0) ->
    _witness_Shape@2_0 = erlang:element(1,
                                        _witnesses_where_generic_caller@0_0),
    _vtable_Shape@3_0 = erlang:element(1,
                                       _witness_Shape@2_0),
    _fn_Shape_area@4_0 = erlang:element(1,
                                        _vtable_Shape@3_0),
    _shape@5_0 = _shape@1_0,
    _fn_Shape_area@4_0(_witness_Shape@2_0, _shape@5_0).

generic_caller_dispatches_through_witness() ->
    _witness_Shape@0_0 =
        'inline::Shape::$patina_witness<inline::Square>'(),
    _witnesses_where_generic_caller@1_0 =
        {_witness_Shape@0_0},
    generic_caller(_witnesses_where_generic_caller@1_0, 5).

'inline::Shape::$patina_witness<inline::Circle>'() ->
    {{fun 'Elixir.Patina.Inline':'inline::Shape::area<inline::Circle>'/2,
      fun 'Elixir.Patina.Inline':'inline::Shape::double_area'/2},
     {},
     {}}.

'inline::Shape::$patina_witness<inline::Square>'() ->
    {{fun 'Elixir.Patina.Inline':'inline::Shape::area<inline::Square>'/2,
      fun 'Elixir.Patina.Inline':'inline::Shape::double_area'/2},
     {},
     {}}.

'inline::Shape::area<inline::Circle>'(_witness_Shape@0_0,
                                      _self@1_0) ->
    _self@1_0 * _self@1_0 * 3.

'inline::Shape::area<inline::Square>'(_witness_Shape@0_0,
                                      _self@1_0) ->
    _self@1_0 * _self@1_0.

'inline::Shape::double_area'(_witness_Shape@0_0,
                             _self@1_0) ->
    _vtable_Shape@2_0 = erlang:element(1,
                                       _witness_Shape@0_0),
    _fn_Shape_area@3_0 = erlang:element(1,
                                        _vtable_Shape@2_0),
    _fn_Shape_area@3_0(_witness_Shape@0_0, _self@1_0) * 2.

inlines_closure() ->
    begin
        _n@0_0 = 1, fun (_x@1_0) -> _x@1_0 + _n@0_0 end
    end(2).

inlines_default_method() ->
    _self@0_0 = 3,
    begin _self@1_0 = _self@0_0, _self@1_0 * _self@1_0 end *
        2.

inlines_each_call_separately() ->
    begin _a@0_0 = 1, _b@1_0 = 2, _a@0_0 + _b@1_0 end *
        begin _a@2_0 = 3, _b@3_0 = 4, _a@2_0 + _b@3_0 end.

inlines_free_fn() ->
    _a@0_0 = 1,
    _b@1_0 = 2,
    _a@0_0 + _b@1_0.

inlines_impl_method() ->
    _self@0_0 = 3,
    _self@0_0 * _self@0_0.

inlines_inherent_method() ->
    _self@0_0 = 3,
    _self@0_0.

'inlines_loop$patina_loop_0'(_iter@3_0, _total@1_0) ->
    case [] of
        {'$patina_label_0', _total@1_2} -> _total@1_2;
        _ ->
            case [] of
                {'$patina_label_1', _iter@3_1, _total@1_1} ->
                    '$patina_marker':jump('$patina_label_0', _total@1_1),
                    [];
                _ ->
                    case [] of
                        {'$patina_label_2', _next@16_0, _i@17_0} ->
                            _iter@3_1 = _next@16_0,
                            _total@1_1 = _total@1_0 + _i@17_0,
                            {};
                        _ ->
                            _branch_value@18_0 = begin
                                                     _self@4_0 = _iter@3_0,
                                                     {'Elixir.Patina.Core.Range.Range',
                                                      _start@5_0,
                                                      _end@6_0} =
                                                         _self@4_0,
                                                     case _start@5_0 < _end@6_0
                                                         of
                                                         true ->
                                                             _0@9_0 = begin
                                                                          _element@8_0 =
                                                                              begin
                                                                                  _start@7_0 =
                                                                                      _start@5_0
                                                                                          +
                                                                                          1,
                                                                                  erlang:setelement(2,
                                                                                                    _self@4_0,
                                                                                                    _start@7_0)
                                                                              end,
                                                                          {_start@5_0,
                                                                           _element@8_0}
                                                                      end,
                                                             case _0@9_0 of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@3_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@12_0 =
                                                                     {_i@10_0,
                                                                      _next@11_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@11_0,
                                                                                           _i@10_0),
                                                                     []
                                                             end;
                                                         _ ->
                                                             case nil of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@3_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@15_0 =
                                                                     {_i@13_0,
                                                                      _next@14_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@14_0,
                                                                                           _i@13_0),
                                                                     []
                                                             end
                                                     end
                                                 end,
                            _iter@3_1 = _iter@3_0,
                            _total@1_1 = _total@1_0,
                            _branch_value@18_0
                    end
            end,
            'inlines_loop$patina_loop_0'(_iter@3_1, _total@1_1)
    end.

inlines_loop() ->
    _n@0_0 = 4,
    _total@1_0 = 0,
    _iter@3_0 = begin
                    _self@2_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _n@0_0},
                    _self@2_0
                end,
    _total@1_1 = 'inlines_loop$patina_loop_0'(_iter@3_0,
                                              _total@1_0),
    _total@1_1.

inlines_nested_inline_calls() ->
    _a@0_0 = 1,
    _b@1_0 = 2,
    _a@4_0 = begin
                 _a@2_0 = _a@0_0, _b@3_0 = _b@1_0, _a@2_0 + _b@3_0
             end,
    _b@5_0 = _b@1_0,
    _a@4_0 + _b@5_0.

plus_limit(_x@0_0) ->
    _const_LIMIT@1_0 = 2 + 3,
    _x@0_0 + _const_LIMIT@1_0.

recursion_inlines_once() ->
    _n@0_0 = 3,
    case _n@0_0 =:= 0 of
        true -> 0;
        _ -> countdown(_n@0_0 - 1) + 1
    end.

return_leaves_only_the_copy(_x@0_0) ->
    begin
        _x@1_0 = _x@0_0,
        case [] of
            {'$patina_label_0', _jump_value@2_0} -> _jump_value@2_0;
            _ ->
                case _x@1_0 > 10 of
                    true ->
                        '$patina_marker':jump('$patina_label_0', 10),
                        [];
                    _ -> {}
                end,
                _x@1_0
        end
    end
        + 1.

'sum_to$patina_loop_0'(_iter@3_0, _total@1_0) ->
    case [] of
        {'$patina_label_0', _total@1_2} -> _total@1_2;
        _ ->
            case [] of
                {'$patina_label_1', _iter@3_1, _total@1_1} ->
                    '$patina_marker':jump('$patina_label_0', _total@1_1),
                    [];
                _ ->
                    case [] of
                        {'$patina_label_2', _next@16_0, _i@17_0} ->
                            _iter@3_1 = _next@16_0,
                            _total@1_1 = _total@1_0 + _i@17_0,
                            {};
                        _ ->
                            _branch_value@18_0 = begin
                                                     _self@4_0 = _iter@3_0,
                                                     {'Elixir.Patina.Core.Range.Range',
                                                      _start@5_0,
                                                      _end@6_0} =
                                                         _self@4_0,
                                                     case _start@5_0 < _end@6_0
                                                         of
                                                         true ->
                                                             _0@9_0 = begin
                                                                          _element@8_0 =
                                                                              begin
                                                                                  _start@7_0 =
                                                                                      _start@5_0
                                                                                          +
                                                                                          1,
                                                                                  erlang:setelement(2,
                                                                                                    _self@4_0,
                                                                                                    _start@7_0)
                                                                              end,
                                                                          {_start@5_0,
                                                                           _element@8_0}
                                                                      end,
                                                             case _0@9_0 of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@3_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@12_0 =
                                                                     {_i@10_0,
                                                                      _next@11_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@11_0,
                                                                                           _i@10_0),
                                                                     []
                                                             end;
                                                         _ ->
                                                             case nil of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@3_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@15_0 =
                                                                     {_i@13_0,
                                                                      _next@14_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@14_0,
                                                                                           _i@13_0),
                                                                     []
                                                             end
                                                     end
                                                 end,
                            _iter@3_1 = _iter@3_0,
                            _total@1_1 = _total@1_0,
                            _branch_value@18_0
                    end
            end,
            'sum_to$patina_loop_0'(_iter@3_1, _total@1_1)
    end.

sum_to(_n@0_0) ->
    _total@1_0 = 0,
    _iter@3_0 = begin
                    _self@2_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _n@0_0},
                    _self@2_0
                end,
    _total@1_1 = 'sum_to$patina_loop_0'(_iter@3_0,
                                        _total@1_0),
    _total@1_1.

swap({_a@0_0, _b@1_0}) -> {_b@1_0, _a@0_0}.

twice_area_plus_one(_witnesses_where_twice_area_plus_one@0_0,
                    _shape@1_0) ->
    _witness_Shape@2_0 = erlang:element(1,
                                        _witnesses_where_twice_area_plus_one@0_0),
    _witnesses_where_area_plus_one@3_0 =
        {_witness_Shape@2_0},
    area_plus_one(_witnesses_where_area_plus_one@3_0,
                  _shape@1_0)
        * 2.
