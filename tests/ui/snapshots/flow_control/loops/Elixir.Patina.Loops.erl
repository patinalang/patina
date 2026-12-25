-file("tests/ui/src/flow_control/loops.pt", 1).

-module('Elixir.Patina.Loops').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         normal_continue/1,
         loop_value/1,
         zero_parameter_loop/0,
         initialize_in_loop/0,
         while_sum/2,
         nested/2,
         return_from_loop/1,
         return_from_nested/2,
         return_from_nested_uneven_rebinds/2,
         continue_outer/1,
         continue_through_middle/1,
         cast_loop_value/0,
         helper_names/1,
         trait_helper_names/1,
         continue_and_break_in_try/1,
         break_in_catch/2,
         continue_in_catch/2,
         break_and_continue_in_after/1,
         return_in_try_in_loop/1,
         return_in_after_in_loop/1,
         continue_outer_from_try/1,
         loop_in_try/1,
         overwrite_after_if_without_else/1,
         read_unchanged_vars_after_loop/0,
         unreachable_read_after_break/1,
         break_outer_through_after/3,
         loop_in_closure_reads_captures/3,
         binary_size_uses_segment_in_loop/2,
         pin_reassigned_var_after_loop/2,
         'loops::Count::count<loops::Counter<int>>'/3,
         'loops::Count::$patina_witness<loops::Counter<int>>'/0,
         'loops::Count::count<loops::Counter<str>>'/3,
         'loops::Count::$patina_witness<loops::Counter<str>>'/0]).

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

'normal_continue$patina_loop_0'(_count@1_0, _total@2_0,
                                _limit@0_0) ->
    case [] of
        {'$patina_label_1', _count@1_2, _total@2_2} ->
            {_count@1_2, _total@2_2};
        _ ->
            case [] of
                {'$patina_label_0', _count@1_1, _total@2_1} -> {};
                _ ->
                    _count@1_1 = _count@1_0 + 1,
                    case _count@1_1 rem 2 =:= 0 of
                        true ->
                            '$patina_marker':jump('$patina_label_0',
                                                  _count@1_1,
                                                  _total@2_0),
                            [];
                        _ -> {}
                    end,
                    _total@2_1 = _total@2_0 + _count@1_1,
                    case _count@1_1 >= _limit@0_0 of
                        true ->
                            '$patina_marker':jump('$patina_label_1',
                                                  _count@1_1,
                                                  _total@2_1),
                            [];
                        _ -> {}
                    end
            end,
            'normal_continue$patina_loop_0'(_count@1_1,
                                            _total@2_1,
                                            _limit@0_0)
    end.

normal_continue(_limit@0_0) ->
    _count@1_0 = 0,
    _total@2_0 = 0,
    {_count@1_1, _total@2_1} =
        'normal_continue$patina_loop_0'(_count@1_0,
                                        _total@2_0,
                                        _limit@0_0),
    _total@2_1 * 100 + _count@1_1.

'loop_value$patina_loop_0'(_counter@1_0, _target@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0, _counter@1_2} ->
            {_jump_value@3_0, _counter@1_2};
        _ ->
            _counter@1_1 = _counter@1_0 + 1,
            case _counter@1_1 =:= _target@0_0 of
                true ->
                    _jump_value@2_0 = _counter@1_1 * 2,
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@2_0,
                                          _counter@1_1),
                    [];
                _ -> {}
            end,
            'loop_value$patina_loop_0'(_counter@1_1, _target@0_0)
    end.

loop_value(_target@0_0) ->
    _counter@1_0 = 0,
    _result@5_0 = begin
                      {_jump_value@4_0, _counter@1_1} =
                          'loop_value$patina_loop_0'(_counter@1_0, _target@0_0),
                      _jump_value@4_0
                  end,
    _result@5_0 * 10 + _counter@1_1.

'zero_parameter_loop$patina_loop_0'() ->
    case [] of
        {'$patina_label_0', _jump_value@0_0} -> _jump_value@0_0;
        _ ->
            '$patina_marker':jump('$patina_label_0', 7),
            [],
            'zero_parameter_loop$patina_loop_0'()
    end.

zero_parameter_loop() ->
    _jump_value@1_0 = 'zero_parameter_loop$patina_loop_0'(),
    _jump_value@1_0.

'initialize_in_loop$patina_loop_0'(_value@0_0) ->
    case [] of
        {'$patina_label_0', _value@0_2} -> _value@0_2;
        _ ->
            _value@0_1 = 7,
            '$patina_marker':jump('$patina_label_0', _value@0_1),
            [],
            'initialize_in_loop$patina_loop_0'(_value@0_1)
    end.

initialize_in_loop() ->
    _value@0_0 = {},
    _value@0_1 =
        'initialize_in_loop$patina_loop_0'(_value@0_0),
    _value@0_1.

'while_sum$patina_loop_0'(_n@2_0, _total@3_0,
                          _limit@1_0) ->
    case [] of
        {'$patina_label_0', _n@2_2, _total@3_2} ->
            {_n@2_2, _total@3_2};
        _ ->
            case _n@2_0 < _limit@1_0 of
                true ->
                    _total@3_1 = _total@3_0 + _n@2_0,
                    _n@2_1 = _n@2_0 + 1,
                    {};
                _ ->
                    _branch_value@4_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _n@2_0,
                                                                  _total@3_0),
                                            []
                                        end,
                    _total@3_1 = _total@3_0,
                    _n@2_1 = _n@2_0,
                    _branch_value@4_0
            end,
            'while_sum$patina_loop_0'(_n@2_1,
                                      _total@3_1,
                                      _limit@1_0)
    end.

while_sum(_start@0_0, _limit@1_0) ->
    _n@2_0 = _start@0_0,
    _total@3_0 = 0,
    {_n@2_1, _total@3_1} = 'while_sum$patina_loop_0'(_n@2_0,
                                                     _total@3_0,
                                                     _limit@1_0),
    _total@3_1 * 100 + _n@2_1.

'nested$patina_loop_1'(_inner@4_0, _visits@3_0,
                       _inner_limit@1_0, _outer@2_1) ->
    case [] of
        {'$patina_label_1', _visits@3_2} -> _visits@3_2;
        _ ->
            case [] of
                {'$patina_label_0', _inner@4_1, _visits@3_1} -> {};
                _ ->
                    _inner@4_1 = _inner@4_0 + 1,
                    case _inner@4_1 < _inner_limit@1_0 of
                        true ->
                            '$patina_marker':jump('$patina_label_0',
                                                  _inner@4_1,
                                                  _visits@3_0),
                            [];
                        _ -> {}
                    end,
                    _visits@3_1 = _visits@3_0 +
                                      (_outer@2_1 * 10 + _inner@4_1),
                    '$patina_marker':jump('$patina_label_1', _visits@3_1),
                    []
            end,
            'nested$patina_loop_1'(_inner@4_1,
                                   _visits@3_1,
                                   _inner_limit@1_0,
                                   _outer@2_1)
    end.

'nested$patina_loop_0'(_outer@2_0, _visits@3_0,
                       _inner_limit@1_0, _outer_limit@0_0) ->
    case [] of
        {'$patina_label_2', _outer@2_2, _visits@3_2} ->
            {_outer@2_2, _visits@3_2};
        _ ->
            _outer@2_1 = _outer@2_0 + 1,
            _inner@4_0 = 0,
            _visits@3_1 = 'nested$patina_loop_1'(_inner@4_0,
                                                 _visits@3_0,
                                                 _inner_limit@1_0,
                                                 _outer@2_1),
            case _outer@2_1 >= _outer_limit@0_0 of
                true ->
                    '$patina_marker':jump('$patina_label_2',
                                          _outer@2_1,
                                          _visits@3_1),
                    [];
                _ -> {}
            end,
            'nested$patina_loop_0'(_outer@2_1,
                                   _visits@3_1,
                                   _inner_limit@1_0,
                                   _outer_limit@0_0)
    end.

nested(_outer_limit@0_0, _inner_limit@1_0) ->
    _outer@2_0 = 0,
    _visits@3_0 = 0,
    {_outer@2_1, _visits@3_1} =
        'nested$patina_loop_0'(_outer@2_0,
                               _visits@3_0,
                               _inner_limit@1_0,
                               _outer_limit@0_0),
    _visits@3_1 * 100 + _outer@2_1.

'return_from_loop$patina_loop_0'(_n@1_0,
                                 _stop_at@0_0) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            _n@1_1 = _n@1_0 + 1,
            case _n@1_1 =:= _stop_at@0_0 of
                true ->
                    _jump_value@2_0 = _n@1_1 * 10,
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@2_0),
                    [];
                _ -> {}
            end,
            case _n@1_1 >= 10 of
                true ->
                    '$patina_marker':jump('$patina_label_1'),
                    [];
                _ -> {}
            end,
            'return_from_loop$patina_loop_0'(_n@1_1, _stop_at@0_0)
    end.

return_from_loop(_stop_at@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _n@1_0 = 0,
            'return_from_loop$patina_loop_0'(_n@1_0, _stop_at@0_0),
            -1
    end.

'return_from_nested$patina_loop_1'(_inner@3_0,
                                   _outer@2_1, _outer_stop@0_0,
                                   _inner_stop@1_0) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            _inner@3_1 = _inner@3_0 + 1,
            case _outer@2_1 =:= _outer_stop@0_0 andalso
                     _inner@3_1 =:= _inner_stop@1_0
                of
                true ->
                    _jump_value@4_0 = _outer@2_1 * 100 + _inner@3_1,
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@4_0),
                    [];
                _ -> {}
            end,
            case _inner@3_1 >= 3 of
                true ->
                    '$patina_marker':jump('$patina_label_1'),
                    [];
                _ -> {}
            end,
            'return_from_nested$patina_loop_1'(_inner@3_1,
                                               _outer@2_1,
                                               _outer_stop@0_0,
                                               _inner_stop@1_0)
    end.

'return_from_nested$patina_loop_0'(_outer@2_0,
                                   _outer_stop@0_0, _inner_stop@1_0) ->
    case [] of
        {'$patina_label_2'} -> {};
        _ ->
            _outer@2_1 = _outer@2_0 + 1,
            _inner@3_0 = 0,
            'return_from_nested$patina_loop_1'(_inner@3_0,
                                               _outer@2_1,
                                               _outer_stop@0_0,
                                               _inner_stop@1_0),
            case _outer@2_1 >= 3 of
                true ->
                    '$patina_marker':jump('$patina_label_2'),
                    [];
                _ -> {}
            end,
            'return_from_nested$patina_loop_0'(_outer@2_1,
                                               _outer_stop@0_0,
                                               _inner_stop@1_0)
    end.

return_from_nested(_outer_stop@0_0, _inner_stop@1_0) ->
    case [] of
        {'$patina_label_0', _jump_value@5_0} -> _jump_value@5_0;
        _ ->
            _outer@2_0 = 0,
            'return_from_nested$patina_loop_0'(_outer@2_0,
                                               _outer_stop@0_0,
                                               _inner_stop@1_0),
            -1
    end.

'return_from_nested_uneven_rebinds$patina_loop_1'(_inner@4_0,
                                                  _a@2_1, _outer_stop@0_0,
                                                  _inner_stop@1_0, _b@3_1) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            _inner@4_1 = _inner@4_0 + 1,
            case _a@2_1 =:= _outer_stop@0_0 andalso
                     _inner@4_1 =:= _inner_stop@1_0
                of
                true ->
                    _jump_value@5_0 = _a@2_1 * 1000 + _b@3_1 * 10 +
                                          _inner@4_1,
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@5_0),
                    [];
                _ -> {}
            end,
            case _inner@4_1 >= 3 of
                true ->
                    '$patina_marker':jump('$patina_label_1'),
                    [];
                _ -> {}
            end,
            'return_from_nested_uneven_rebinds$patina_loop_1'(_inner@4_1,
                                                              _a@2_1,
                                                              _outer_stop@0_0,
                                                              _inner_stop@1_0,
                                                              _b@3_1)
    end.

'return_from_nested_uneven_rebinds$patina_loop_0'(_a@2_0,
                                                  _b@3_0, _outer_stop@0_0,
                                                  _inner_stop@1_0) ->
    case [] of
        {'$patina_label_2'} -> {};
        _ ->
            _a@2_1 = _a@2_0 + 1,
            _b@3_1 = _b@3_0 + 10,
            _inner@4_0 = 0,
            'return_from_nested_uneven_rebinds$patina_loop_1'(_inner@4_0,
                                                              _a@2_1,
                                                              _outer_stop@0_0,
                                                              _inner_stop@1_0,
                                                              _b@3_1),
            case _a@2_1 >= 3 of
                true ->
                    '$patina_marker':jump('$patina_label_2'),
                    [];
                _ -> {}
            end,
            'return_from_nested_uneven_rebinds$patina_loop_0'(_a@2_1,
                                                              _b@3_1,
                                                              _outer_stop@0_0,
                                                              _inner_stop@1_0)
    end.

return_from_nested_uneven_rebinds(_outer_stop@0_0,
                                  _inner_stop@1_0) ->
    case [] of
        {'$patina_label_0', _jump_value@6_0} -> _jump_value@6_0;
        _ ->
            _a@2_0 = 0,
            _b@3_0 = 0,
            'return_from_nested_uneven_rebinds$patina_loop_0'(_a@2_0,
                                                              _b@3_0,
                                                              _outer_stop@0_0,
                                                              _inner_stop@1_0),
            -1
    end.

'continue_outer$patina_loop_1'(_visits@2_0, _outer@1_1,
                               _limit@0_0) ->
    _visits@2_1 = _visits@2_0 + 1,
    case _outer@1_1 < _limit@0_0 of
        true ->
            '$patina_marker':jump('$patina_label_0',
                                  _outer@1_1,
                                  _visits@2_1),
            [];
        _ -> {}
    end,
    '$patina_marker':jump('$patina_label_1',
                          _outer@1_1,
                          _visits@2_1),
    [],
    'continue_outer$patina_loop_1'(_visits@2_1,
                                   _outer@1_1,
                                   _limit@0_0).

'continue_outer$patina_loop_0'(_outer@1_0, _visits@2_0,
                               _limit@0_0) ->
    case [] of
        {'$patina_label_1', _outer@1_2, _visits@2_2} ->
            {_outer@1_2, _visits@2_2};
        _ ->
            case [] of
                {'$patina_label_0', _outer@1_1, _visits@2_1} -> {};
                _ ->
                    _branch_value@3_0 = begin
                                            _outer@1_1 = _outer@1_0 + 1,
                                            'continue_outer$patina_loop_1'(_visits@2_0,
                                                                           _outer@1_1,
                                                                           _limit@0_0)
                                        end,
                    _visits@2_1 = _visits@2_0,
                    _branch_value@3_0
            end,
            'continue_outer$patina_loop_0'(_outer@1_1,
                                           _visits@2_1,
                                           _limit@0_0)
    end.

continue_outer(_limit@0_0) ->
    _outer@1_0 = 0,
    _visits@2_0 = 0,
    {_outer@1_1, _visits@2_1} =
        'continue_outer$patina_loop_0'(_outer@1_0,
                                       _visits@2_0,
                                       _limit@0_0),
    _visits@2_1 * 100 + _outer@1_1.

'continue_through_middle$patina_loop_2'(_visits@2_0,
                                        _outer@1_1, _limit@0_0) ->
    _visits@2_1 = _visits@2_0 + 1,
    case _outer@1_1 < _limit@0_0 of
        true ->
            '$patina_marker':jump('$patina_label_0',
                                  _outer@1_1,
                                  _visits@2_1),
            [];
        _ -> {}
    end,
    '$patina_marker':jump('$patina_label_1',
                          _outer@1_1,
                          _visits@2_1),
    [],
    'continue_through_middle$patina_loop_2'(_visits@2_1,
                                            _outer@1_1,
                                            _limit@0_0).

'continue_through_middle$patina_loop_1'(_visits@2_0,
                                        _outer@1_1, _limit@0_0) ->
    'continue_through_middle$patina_loop_2'(_visits@2_0,
                                            _outer@1_1,
                                            _limit@0_0),
    'continue_through_middle$patina_loop_1'(_visits@2_0,
                                            _outer@1_1,
                                            _limit@0_0).

'continue_through_middle$patina_loop_0'(_outer@1_0,
                                        _visits@2_0, _limit@0_0) ->
    case [] of
        {'$patina_label_1', _outer@1_2, _visits@2_2} ->
            {_outer@1_2, _visits@2_2};
        _ ->
            case [] of
                {'$patina_label_0', _outer@1_1, _visits@2_1} -> {};
                _ ->
                    _branch_value@3_0 = begin
                                            _outer@1_1 = _outer@1_0 + 1,
                                            'continue_through_middle$patina_loop_1'(_visits@2_0,
                                                                                    _outer@1_1,
                                                                                    _limit@0_0)
                                        end,
                    _visits@2_1 = _visits@2_0,
                    _branch_value@3_0
            end,
            'continue_through_middle$patina_loop_0'(_outer@1_1,
                                                    _visits@2_1,
                                                    _limit@0_0)
    end.

continue_through_middle(_limit@0_0) ->
    _outer@1_0 = 0,
    _visits@2_0 = 0,
    {_outer@1_1, _visits@2_1} =
        'continue_through_middle$patina_loop_0'(_outer@1_0,
                                                _visits@2_0,
                                                _limit@0_0),
    _visits@2_1 * 100 + _outer@1_1.

'cast_loop_value$patina_loop_0'() ->
    case [] of
        {'$patina_label_0', _jump_value@0_0} -> _jump_value@0_0;
        _ ->
            '$patina_marker':jump('$patina_label_0', 1),
            [],
            'cast_loop_value$patina_loop_0'()
    end.

cast_loop_value() ->
    _value@2_0 = begin
                     _jump_value@1_0 = 'cast_loop_value$patina_loop_0'(),
                     _jump_value@1_0
                 end,
    _value@2_0.

'helper_names$patina_loop_0'(_i@2_0, _total@1_0,
                             _limit@0_0) ->
    case [] of
        {'$patina_label_0', _total@1_2} -> _total@1_2;
        _ ->
            case _i@2_0 < _limit@0_0 of
                true ->
                    _total@1_1 = _total@1_0 + 1,
                    _i@2_1 = _i@2_0 + 1,
                    {};
                _ ->
                    _branch_value@3_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _total@1_0),
                                            []
                                        end,
                    _total@1_1 = _total@1_0,
                    _i@2_1 = _i@2_0,
                    _branch_value@3_0
            end,
            'helper_names$patina_loop_0'(_i@2_1,
                                         _total@1_1,
                                         _limit@0_0)
    end.

'helper_names$patina_loop_2'(_k@5_0, _total@1_1,
                             _limit@0_0) ->
    case [] of
        {'$patina_label_1', _total@1_3} -> _total@1_3;
        _ ->
            case _k@5_0 < _limit@0_0 of
                true ->
                    _total@1_2 = _total@1_1 + 10,
                    _k@5_1 = _k@5_0 + 1,
                    {};
                _ ->
                    _branch_value@6_0 = begin
                                            '$patina_marker':jump('$patina_label_1',
                                                                  _total@1_1),
                                            []
                                        end,
                    _total@1_2 = _total@1_1,
                    _k@5_1 = _k@5_0,
                    _branch_value@6_0
            end,
            'helper_names$patina_loop_2'(_k@5_1,
                                         _total@1_2,
                                         _limit@0_0)
    end.

'helper_names$patina_loop_3'(_l@7_0, _total@1_2,
                             _limit@0_0) ->
    case [] of
        {'$patina_label_2', _total@1_4} -> _total@1_4;
        _ ->
            case _l@7_0 < _limit@0_0 of
                true ->
                    _total@1_3 = _total@1_2 + 100,
                    _l@7_1 = _l@7_0 + 1,
                    {};
                _ ->
                    _branch_value@8_0 = begin
                                            '$patina_marker':jump('$patina_label_2',
                                                                  _total@1_2),
                                            []
                                        end,
                    _total@1_3 = _total@1_2,
                    _l@7_1 = _l@7_0,
                    _branch_value@8_0
            end,
            'helper_names$patina_loop_3'(_l@7_1,
                                         _total@1_3,
                                         _limit@0_0)
    end.

'helper_names$patina_loop_1'(_j@4_0, _total@1_1,
                             _limit@0_0) ->
    case [] of
        {'$patina_label_3', _total@1_4} -> _total@1_4;
        _ ->
            case _j@4_0 < _limit@0_0 of
                true ->
                    _k@5_0 = 0,
                    _total@1_2 = 'helper_names$patina_loop_2'(_k@5_0,
                                                              _total@1_1,
                                                              _limit@0_0),
                    _l@7_0 = 0,
                    _total@1_3 = 'helper_names$patina_loop_3'(_l@7_0,
                                                              _total@1_2,
                                                              _limit@0_0),
                    _j@4_1 = _j@4_0 + 1,
                    {};
                _ ->
                    _branch_value@9_0 = begin
                                            '$patina_marker':jump('$patina_label_3',
                                                                  _total@1_1),
                                            []
                                        end,
                    _total@1_3 = _total@1_1,
                    _j@4_1 = _j@4_0,
                    _branch_value@9_0
            end,
            'helper_names$patina_loop_1'(_j@4_1,
                                         _total@1_3,
                                         _limit@0_0)
    end.

'helper_names$patina_loop_4'(_m@11_0, _n@10_0) ->
    case [] of
        {'$patina_label_4', _m@11_2} -> _m@11_2;
        _ ->
            case _m@11_0 < _n@10_0 of
                true ->
                    _m@11_1 = _m@11_0 + 1,
                    {};
                _ ->
                    _branch_value@12_0 = begin
                                             '$patina_marker':jump('$patina_label_4',
                                                                   _m@11_0),
                                             []
                                         end,
                    _m@11_1 = _m@11_0,
                    _branch_value@12_0
            end,
            'helper_names$patina_loop_4'(_m@11_1, _n@10_0)
    end.

helper_names(_limit@0_0) ->
    _total@1_0 = 0,
    _i@2_0 = 0,
    _total@1_1 = 'helper_names$patina_loop_0'(_i@2_0,
                                              _total@1_0,
                                              _limit@0_0),
    _j@4_0 = 0,
    _total@1_2 = 'helper_names$patina_loop_1'(_j@4_0,
                                              _total@1_1,
                                              _limit@0_0),
    _f@13_0 = fun (_n@10_0) ->
                      _m@11_0 = 0,
                      _m@11_1 = 'helper_names$patina_loop_4'(_m@11_0,
                                                             _n@10_0),
                      _m@11_1 * 1000
              end,
    _total@1_2 + _f@13_0(_limit@0_0).

trait_helper_names(_limit@0_0) ->
    _witness_Count@1_0 =
        'loops::Count::$patina_witness<loops::Counter<int>>'(),
    _witness_Count@2_0 =
        'loops::Count::$patina_witness<loops::Counter<str>>'(),
    'loops::Count::count<loops::Counter<int>>'(_witness_Count@1_0,
                                               0,
                                               _limit@0_0)
        +
        'loops::Count::count<loops::Counter<str>>'(_witness_Count@2_0,
                                                   <<"a"/utf8>>,
                                                   _limit@0_0).

note(_value@0_0) ->
    _notes@1_0 = erlang:get(notes),
    erlang:put(notes, [_value@0_0 | _notes@1_0]),
    {}.

'continue_and_break_in_try$patina_loop_0'(_n@1_0,
                                          _limit@0_0) ->
    case [] of
        {'$patina_label_1', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            case [] of
                {'$patina_label_0', _n@1_1} -> {};
                _ ->
                    _n@1_1 = _n@1_0 + 1,
                    try case _n@1_1 < _limit@0_0 of
                            true ->
                                '$patina_marker':jump('$patina_label_0',
                                                      _n@1_1),
                                [];
                            _ -> {}
                        end,
                        case _n@1_1 >= _limit@0_0 of
                            true ->
                                _jump_value@2_0 = _n@1_1 * 10,
                                '$patina_marker':jump('$patina_label_1',
                                                      _jump_value@2_0),
                                [];
                            _ -> {}
                        end
                    after
                        note(_n@1_1)
                    end
            end,
            'continue_and_break_in_try$patina_loop_0'(_n@1_1,
                                                      _limit@0_0)
    end.

continue_and_break_in_try(_limit@0_0) ->
    _n@1_0 = 0,
    _jump_value@4_0 =
        'continue_and_break_in_try$patina_loop_0'(_n@1_0,
                                                  _limit@0_0),
    _jump_value@4_0.

'break_in_catch$patina_loop_0'(_n@2_0, _f@1_0,
                               _limit@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _n@2_1 = _n@2_0 + 1,
            try _f@1_0(_n@2_1), {} catch
                error:_ ->
                    '$patina_marker':jump('$patina_label_0', _n@2_1),
                    []
            after
                note(_n@2_1)
            end,
            case _n@2_1 >= _limit@0_0 of
                true ->
                    '$patina_marker':jump('$patina_label_0', -1),
                    [];
                _ -> {}
            end,
            'break_in_catch$patina_loop_0'(_n@2_1,
                                           _f@1_0,
                                           _limit@0_0)
    end.

break_in_catch(_limit@0_0, _f@1_0) ->
    _n@2_0 = 0,
    _jump_value@4_0 = 'break_in_catch$patina_loop_0'(_n@2_0,
                                                     _f@1_0,
                                                     _limit@0_0),
    _jump_value@4_0.

'continue_in_catch$patina_loop_0'(_n@2_0, _passed@3_0,
                                  _limit@0_0, _f@1_0) ->
    case [] of
        {'$patina_label_0', _jump_value@4_0} -> _jump_value@4_0;
        _ ->
            case [] of
                {'$patina_label_1', _n@2_1, _passed@3_1} -> {};
                _ ->
                    _n@2_1 = _n@2_0 + 1,
                    case _n@2_1 > _limit@0_0 of
                        true ->
                            '$patina_marker':jump('$patina_label_0',
                                                  _passed@3_0),
                            [];
                        _ -> {}
                    end,
                    try _f@1_0(_n@2_1), {} catch
                        error:_ ->
                            '$patina_marker':jump('$patina_label_1',
                                                  _n@2_1,
                                                  _passed@3_0),
                            []
                    after
                        note(_n@2_1)
                    end,
                    _passed@3_1 = _passed@3_0 + 1,
                    {}
            end,
            'continue_in_catch$patina_loop_0'(_n@2_1,
                                              _passed@3_1,
                                              _limit@0_0,
                                              _f@1_0)
    end.

continue_in_catch(_limit@0_0, _f@1_0) ->
    _n@2_0 = 0,
    _passed@3_0 = 0,
    _jump_value@5_0 =
        'continue_in_catch$patina_loop_0'(_n@2_0,
                                          _passed@3_0,
                                          _limit@0_0,
                                          _f@1_0),
    _jump_value@5_0.

'break_and_continue_in_after$patina_loop_0'(_n@1_0,
                                            _odd@2_0, _limit@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@4_0} -> _jump_value@4_0;
        _ ->
            case [] of
                {'$patina_label_1', _n@1_1, _odd@2_1} -> {};
                _ ->
                    _n@1_1 = _n@1_0 + 1,
                    try note(_n@1_1) after
                        case _n@1_1 >= _limit@0_0 of
                            true ->
                                _jump_value@3_0 = _n@1_1 * 10 + _odd@2_0,
                                '$patina_marker':jump('$patina_label_0',
                                                      _jump_value@3_0),
                                [];
                            _ -> {}
                        end,
                        case _n@1_1 rem 2 =:= 0 of
                            true ->
                                '$patina_marker':jump('$patina_label_1',
                                                      _n@1_1,
                                                      _odd@2_0),
                                [];
                            _ -> {}
                        end
                    end,
                    _odd@2_1 = _odd@2_0 + 1,
                    {}
            end,
            'break_and_continue_in_after$patina_loop_0'(_n@1_1,
                                                        _odd@2_1,
                                                        _limit@0_0)
    end.

break_and_continue_in_after(_limit@0_0) ->
    _n@1_0 = 0,
    _odd@2_0 = 0,
    _jump_value@5_0 =
        'break_and_continue_in_after$patina_loop_0'(_n@1_0,
                                                    _odd@2_0,
                                                    _limit@0_0),
    _jump_value@5_0.

'return_in_try_in_loop$patina_loop_0'(_n@1_0,
                                      _stop@0_0) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            _n@1_1 = _n@1_0 + 1,
            try case _n@1_1 =:= _stop@0_0 of
                    true ->
                        _jump_value@2_0 = _n@1_1 * 10,
                        '$patina_marker':jump('$patina_label_0',
                                              _jump_value@2_0),
                        [];
                    _ -> {}
                end
            after
                note(_n@1_1)
            end,
            case _n@1_1 >= 5 of
                true ->
                    '$patina_marker':jump('$patina_label_1'),
                    [];
                _ -> {}
            end,
            'return_in_try_in_loop$patina_loop_0'(_n@1_1, _stop@0_0)
    end.

return_in_try_in_loop(_stop@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _n@1_0 = 0,
            'return_in_try_in_loop$patina_loop_0'(_n@1_0,
                                                  _stop@0_0),
            -1
    end.

'return_in_after_in_loop$patina_loop_0'(_n@1_0,
                                        _stop@0_0) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            _n@1_1 = _n@1_0 + 1,
            try note(_n@1_1) after
                case _n@1_1 =:= _stop@0_0 of
                    true ->
                        _jump_value@2_0 = _n@1_1 * 10,
                        '$patina_marker':jump('$patina_label_0',
                                              _jump_value@2_0),
                        [];
                    _ -> {}
                end
            end,
            case _n@1_1 >= 5 of
                true ->
                    '$patina_marker':jump('$patina_label_1'),
                    [];
                _ -> {}
            end,
            'return_in_after_in_loop$patina_loop_0'(_n@1_1,
                                                    _stop@0_0)
    end.

return_in_after_in_loop(_stop@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _n@1_0 = 0,
            'return_in_after_in_loop$patina_loop_0'(_n@1_0,
                                                    _stop@0_0),
            -1
    end.

'continue_outer_from_try$patina_loop_1'(_visits@2_0,
                                        _outer@1_1, _limit@0_0) ->
    _visits@2_1 = _visits@2_0 + 1,
    try case _outer@1_1 < _limit@0_0 of
            true ->
                '$patina_marker':jump('$patina_label_0',
                                      _outer@1_1,
                                      _visits@2_1),
                [];
            _ -> {}
        end,
        case _outer@1_1 >= _limit@0_0 of
            true ->
                '$patina_marker':jump('$patina_label_1',
                                      _outer@1_1,
                                      _visits@2_1),
                [];
            _ -> {}
        end
    after
        note(_outer@1_1)
    end,
    'continue_outer_from_try$patina_loop_1'(_visits@2_1,
                                            _outer@1_1,
                                            _limit@0_0).

'continue_outer_from_try$patina_loop_0'(_outer@1_0,
                                        _visits@2_0, _limit@0_0) ->
    case [] of
        {'$patina_label_1', _outer@1_2, _visits@2_2} ->
            {_outer@1_2, _visits@2_2};
        _ ->
            case [] of
                {'$patina_label_0', _outer@1_1, _visits@2_1} -> {};
                _ ->
                    _branch_value@3_0 = begin
                                            _outer@1_1 = _outer@1_0 + 1,
                                            'continue_outer_from_try$patina_loop_1'(_visits@2_0,
                                                                                    _outer@1_1,
                                                                                    _limit@0_0)
                                        end,
                    _visits@2_1 = _visits@2_0,
                    _branch_value@3_0
            end,
            'continue_outer_from_try$patina_loop_0'(_outer@1_1,
                                                    _visits@2_1,
                                                    _limit@0_0)
    end.

continue_outer_from_try(_limit@0_0) ->
    _outer@1_0 = 0,
    _visits@2_0 = 0,
    {_outer@1_1, _visits@2_1} =
        'continue_outer_from_try$patina_loop_0'(_outer@1_0,
                                                _visits@2_0,
                                                _limit@0_0),
    _visits@2_1 * 100 + _outer@1_1.

'loop_in_try$patina_loop_0'(_n@1_0, _stop@0_0) ->
    case [] of
        {'$patina_label_1', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _n@1_1 = _n@1_0 + 1,
            case _n@1_1 =:= _stop@0_0 of
                true ->
                    '$patina_marker':jump('$patina_label_0', _n@1_1),
                    [];
                _ -> {}
            end,
            case _n@1_1 >= 5 of
                true ->
                    _jump_value@2_0 = _n@1_1 * 10,
                    '$patina_marker':jump('$patina_label_1',
                                          _jump_value@2_0),
                    [];
                _ -> {}
            end,
            'loop_in_try$patina_loop_0'(_n@1_1, _stop@0_0)
    end.

loop_in_try(_stop@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@6_0} -> _jump_value@6_0;
        _ ->
            _result@5_0 = try _n@1_0 = 0,
                              _jump_value@4_0 =
                                  'loop_in_try$patina_loop_0'(_n@1_0,
                                                              _stop@0_0),
                              _jump_value@4_0
                          after
                              note(0)
                          end,
            _result@5_0 + 1
    end.

'overwrite_after_if_without_else$patina_loop_0'(_x@1_0,
                                                _cond@0_0) ->
    case [] of
        {'$patina_label_0', _x@1_3} -> _x@1_3;
        _ ->
            case _cond@0_0 of
                true ->
                    _x@1_1 = 1,
                    {};
                _ ->
                    _branch_value@2_0 = {},
                    _x@1_1 = _x@1_0,
                    _branch_value@2_0
            end,
            _x@1_2 = 2,
            '$patina_marker':jump('$patina_label_0', _x@1_2),
            [],
            'overwrite_after_if_without_else$patina_loop_0'(_x@1_2,
                                                            _cond@0_0)
    end.

overwrite_after_if_without_else(_cond@0_0) ->
    _x@1_0 = 0,
    _x@1_1 =
        'overwrite_after_if_without_else$patina_loop_0'(_x@1_0,
                                                        _cond@0_0),
    _x@1_1.

'read_unchanged_vars_after_loop$patina_loop_0'() ->
    case [] of
        {'$patina_label_0'} -> {};
        _ ->
            '$patina_marker':jump('$patina_label_0'),
            [],
            'read_unchanged_vars_after_loop$patina_loop_0'()
    end.

read_unchanged_vars_after_loop() ->
    _a@0_0 = 1,
    _b@1_0 = 2,
    _c@2_0 = 3,
    'read_unchanged_vars_after_loop$patina_loop_0'(),
    _a@0_0 + _b@1_0 + _c@2_0.

id(_x@0_0) -> _x@0_0.

'unreachable_read_after_break$patina_loop_0'(_x@0_0) ->
    case [] of
        {'$patina_label_0'} -> {};
        _ ->
            '$patina_marker':jump('$patina_label_0'),
            [],
            id(_x@0_0),
            'unreachable_read_after_break$patina_loop_0'(_x@0_0)
    end.

unreachable_read_after_break(_x@0_0) ->
    'unreachable_read_after_break$patina_loop_0'(_x@0_0),
    0.

'break_outer_through_after$patina_loop_1'(_exit_outer@0_0,
                                          _total@3_1) ->
    case [] of
        {'$patina_label_1'} -> {};
        _ ->
            case _exit_outer@0_0 of
                true ->
                    '$patina_marker':jump('$patina_label_0', _total@3_1),
                    [];
                _ -> {}
            end,
            '$patina_marker':jump('$patina_label_1'),
            [],
            'break_outer_through_after$patina_loop_1'(_exit_outer@0_0,
                                                      _total@3_1)
    end.

'break_outer_through_after$patina_loop_0'(_total@3_0,
                                          _exit_outer@0_0, _recipient@2_0) ->
    case [] of
        {'$patina_label_0', _total@3_3} -> _total@3_3;
        _ ->
            _total@3_1 = _total@3_0 + 1,
            try
                'break_outer_through_after$patina_loop_1'(_exit_outer@0_0,
                                                          _total@3_1),
                {}
            after
                erlang:send(_recipient@2_0, {cleanup, _total@3_1}), {}
            end,
            _total@3_2 = _total@3_1 + 2,
            '$patina_marker':jump('$patina_label_0', _total@3_2),
            [],
            'break_outer_through_after$patina_loop_0'(_total@3_2,
                                                      _exit_outer@0_0,
                                                      _recipient@2_0)
    end.

break_outer_through_after(_exit_outer@0_0, _seed@1_0,
                          _recipient@2_0) ->
    _total@3_0 = _seed@1_0,
    _total@3_1 =
        'break_outer_through_after$patina_loop_0'(_total@3_0,
                                                  _exit_outer@0_0,
                                                  _recipient@2_0),
    _total@3_1.

'loop_in_closure_reads_captures$patina_loop_0'(_i@4_0,
                                               _total@5_0, _limit@1_0,
                                               _offset@2_0) ->
    case [] of
        {'$patina_label_0', _jump_value@7_0} -> _jump_value@7_0;
        _ ->
            case _i@4_0 >= _limit@1_0 of
                true ->
                    _jump_value@6_0 = _total@5_0 + _offset@2_0,
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@6_0),
                    [];
                _ -> {}
            end,
            _i@4_1 = _i@4_0 + 1,
            _total@5_1 = _total@5_0 + _i@4_1,
            'loop_in_closure_reads_captures$patina_loop_0'(_i@4_1,
                                                           _total@5_1,
                                                           _limit@1_0,
                                                           _offset@2_0)
    end.

loop_in_closure_reads_captures(_start@0_0, _limit@1_0,
                               _offset@2_0) ->
    _run@9_0 = fun (_start@3_0) ->
                       _i@4_0 = 0,
                       _total@5_0 = _start@3_0,
                       _jump_value@8_0 =
                           'loop_in_closure_reads_captures$patina_loop_0'(_i@4_0,
                                                                          _total@5_0,
                                                                          _limit@1_0,
                                                                          _offset@2_0),
                       _jump_value@8_0
               end,
    _run@9_0(_start@0_0).

'binary_size_uses_segment_in_loop$patina_loop_0'(_total@2_0,
                                                 _data@0_0, _add@1_0) ->
    case [] of
        {'$patina_label_0', _total@2_2} -> _total@2_2;
        _ ->
            case _data@0_0 of
                <<_n@3_0:8/integer, __bytes@4_0:_n@3_0/binary>> ->
                    _total@2_1 = _total@2_0 + (_n@3_0 + _add@1_0),
                    {};
                _ ->
                    _branch_value@5_0 = {},
                    _total@2_1 = _total@2_0,
                    _branch_value@5_0
            end,
            '$patina_marker':jump('$patina_label_0', _total@2_1),
            [],
            'binary_size_uses_segment_in_loop$patina_loop_0'(_total@2_1,
                                                             _data@0_0,
                                                             _add@1_0)
    end.

binary_size_uses_segment_in_loop(_data@0_0, _add@1_0) ->
    _total@2_0 = 0,
    _total@2_1 =
        'binary_size_uses_segment_in_loop$patina_loop_0'(_total@2_0,
                                                         _data@0_0,
                                                         _add@1_0),
    _total@2_1.

'pin_reassigned_var_after_loop$patina_loop_0'(_expected@2_0) ->
    case [] of
        {'$patina_label_0', _expected@2_2} -> _expected@2_2;
        _ ->
            _expected@2_1 = _expected@2_0 + 1,
            '$patina_marker':jump('$patina_label_0', _expected@2_1),
            [],
            'pin_reassigned_var_after_loop$patina_loop_0'(_expected@2_1)
    end.

pin_reassigned_var_after_loop(_seed@0_0, _actual@1_0) ->
    _expected@2_0 = _seed@0_0,
    _expected@2_1 =
        'pin_reassigned_var_after_loop$patina_loop_0'(_expected@2_0),
    case _actual@1_0 of
        _expected@2_1 -> true;
        _ -> false
    end.

'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_0,
                                                         _limit@2_0) ->
    case [] of
        {'$patina_label_0', _n@3_2} -> _n@3_2;
        _ ->
            case _n@3_0 < _limit@2_0 of
                true ->
                    _n@3_1 = _n@3_0 + 1,
                    {};
                _ ->
                    _branch_value@4_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _n@3_0),
                                            []
                                        end,
                    _n@3_1 = _n@3_0,
                    _branch_value@4_0
            end,
            'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_1,
                                                                     _limit@2_0)
    end.

'loops::Count::count<loops::Counter<int>>'(_witness_Count@0_0,
                                           _self@1_0, _limit@2_0) ->
    _n@3_0 = 0,
    _n@3_1 =
        'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_0,
                                                                 _limit@2_0),
    _n@3_1.

'loops::Count::$patina_witness<loops::Counter<int>>'() ->
    {{fun 'Elixir.Patina.Loops':'loops::Count::count<loops::Counter<int>>'/3},
     {},
     {}}.

'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_0,
                                                         _limit@2_0) ->
    case [] of
        {'$patina_label_0', _n@3_2} -> _n@3_2;
        _ ->
            case _n@3_0 < _limit@2_0 of
                true ->
                    _n@3_1 = _n@3_0 + 2,
                    {};
                _ ->
                    _branch_value@4_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _n@3_0),
                                            []
                                        end,
                    _n@3_1 = _n@3_0,
                    _branch_value@4_0
            end,
            'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_1,
                                                                     _limit@2_0)
    end.

'loops::Count::count<loops::Counter<str>>'(_witness_Count@0_0,
                                           _self@1_0, _limit@2_0) ->
    _n@3_0 = 0,
    _n@3_1 =
        'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_0,
                                                                 _limit@2_0),
    _n@3_1.

'loops::Count::$patina_witness<loops::Counter<str>>'() ->
    {{fun 'Elixir.Patina.Loops':'loops::Count::count<loops::Counter<str>>'/3},
     {},
     {}}.
