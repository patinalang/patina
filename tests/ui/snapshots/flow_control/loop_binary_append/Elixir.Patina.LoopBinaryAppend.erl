-file("tests/ui/src/flow_control/loop_binary_append.pt",
      3).

-module('Elixir.Patina.LoopBinaryAppend').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, repeat/2]).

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

'repeat$patina_loop_0'(_iter@4_0, _acc@2_0, _s@0_0) ->
    case [] of
        {'$patina_label_0', _iter@4_2, _acc@2_2} ->
            {_iter@4_2, _acc@2_2};
        _ ->
            case [] of
                {'$patina_label_1', _iter@4_1, _acc@2_1} ->
                    '$patina_marker':jump('$patina_label_0',
                                          _iter@4_1,
                                          _acc@2_1),
                    [];
                _ ->
                    case [] of
                        {'$patina_label_2', _next@15_0} ->
                            _iter@4_1 = _next@15_0,
                            _acc@2_1 = <<_acc@2_0/binary, _s@0_0/binary>>,
                            {};
                        _ ->
                            _branch_value@16_0 = begin
                                                     _self@5_0 = _iter@4_0,
                                                     {'Elixir.Patina.Core.Range.Range',
                                                      _start@6_0,
                                                      _end@7_0} =
                                                         _self@5_0,
                                                     case _start@6_0 < _end@7_0
                                                         of
                                                         true ->
                                                             _0@10_0 = begin
                                                                           _element@9_0 =
                                                                               begin
                                                                                   _start@8_0 =
                                                                                       _start@6_0
                                                                                           +
                                                                                           1,
                                                                                   erlang:setelement(2,
                                                                                                     _self@5_0,
                                                                                                     _start@8_0)
                                                                               end,
                                                                           {_start@6_0,
                                                                            _element@9_0}
                                                                       end,
                                                             case _0@10_0 of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@4_0,
                                                                                           _acc@2_0),
                                                                     [];
                                                                 _value@12_0 =
                                                                     {_,
                                                                      _next@11_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@11_0),
                                                                     []
                                                             end;
                                                         _ ->
                                                             case nil of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@4_0,
                                                                                           _acc@2_0),
                                                                     [];
                                                                 _value@14_0 =
                                                                     {_,
                                                                      _next@13_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@13_0),
                                                                     []
                                                             end
                                                     end
                                                 end,
                            _iter@4_1 = _iter@4_0,
                            _acc@2_1 = _acc@2_0,
                            _branch_value@16_0
                    end
            end,
            'repeat$patina_loop_0'(_iter@4_1, _acc@2_1, _s@0_0)
    end.

repeat(_s@0_0, _n@1_0) ->
    _acc@2_0 = <<>>,
    _iter@4_0 = begin
                    _self@3_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _n@1_0},
                    _self@3_0
                end,
    {_iter@4_1, _acc@2_1} =
        'repeat$patina_loop_0'(_iter@4_0, _acc@2_0, _s@0_0),
    _acc@2_1.
