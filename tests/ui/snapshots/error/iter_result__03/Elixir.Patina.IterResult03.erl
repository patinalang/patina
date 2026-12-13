-file("tests/ui/src/error/iter_result__03.pt", 4).

-module('Elixir.Patina.IterResult03').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, main/0]).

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

'main$patina_loop_0'(_iter@14_0, _acc@12_0) ->
    case [] of
        {'$patina_label_0', _acc@12_2} -> _acc@12_2;
        _ ->
            case [] of
                {'$patina_label_4', _iter@14_1, _acc@12_1} ->
                    '$patina_marker':jump('$patina_label_0', _acc@12_1),
                    [];
                _ ->
                    case [] of
                        {'$patina_label_5', _next@35_0, _item@36_0} ->
                            _iter@14_1 = _next@35_0,
                            _acc@12_1 = begin
                                            _element@52_0 = case [] of
                                                                {'$patina_label_2',
                                                                 _residual@46_0} ->
                                                                    _jump_value@51_0 =
                                                                        begin
                                                                            _residual@47_0 =
                                                                                _residual@46_0,
                                                                            {error,
                                                                             _e@48_0} =
                                                                                _residual@47_0,
                                                                            _0@50_0 =
                                                                                begin
                                                                                    _value@49_0 =
                                                                                        _e@48_0,
                                                                                    _value@49_0
                                                                                end,
                                                                            {error,
                                                                             _0@50_0}
                                                                        end,
                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                          _jump_value@51_0),
                                                                    [];
                                                                _ ->
                                                                    case [] of
                                                                        {'$patina_label_3',
                                                                         _val@45_0} ->
                                                                            _val@45_0;
                                                                        _ ->
                                                                            _self@37_0 =
                                                                                _item@36_0,
                                                                            case
                                                                                _self@37_0
                                                                                of
                                                                                {ok,
                                                                                 _v@38_0} ->
                                                                                    case
                                                                                        {continue,
                                                                                         _v@38_0}
                                                                                        of
                                                                                        {break,
                                                                                         _residual@39_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _residual@39_0),
                                                                                            [];
                                                                                        {continue,
                                                                                         _val@40_0} ->
                                                                                            '$patina_marker':jump('$patina_label_3',
                                                                                                                  _val@40_0),
                                                                                            []
                                                                                    end;
                                                                                {error,
                                                                                 _e@41_0} ->
                                                                                    _0@42_0 =
                                                                                        {error,
                                                                                         _e@41_0},
                                                                                    case
                                                                                        {break,
                                                                                         _0@42_0}
                                                                                        of
                                                                                        {break,
                                                                                         _residual@43_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _residual@43_0),
                                                                                            [];
                                                                                        {continue,
                                                                                         _val@44_0} ->
                                                                                            '$patina_marker':jump('$patina_label_3',
                                                                                                                  _val@44_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                    end
                                                            end,
                                            [_element@52_0 | _acc@12_0]
                                        end,
                            {};
                        _ ->
                            _branch_value@53_0 = begin
                                                     _self@15_0 = _iter@14_0,
                                                     {'Elixir.Patina.Core.Iter.Map',
                                                      _iter@16_0,
                                                      _mapper@17_0} =
                                                         _self@15_0,
                                                     case begin
                                                              _self@18_0 =
                                                                  _iter@16_0,
                                                              case _self@18_0 of
                                                                  [_head@20_0
                                                                   | _tail@19_0 =
                                                                         _] ->
                                                                      _0@22_0 =
                                                                          begin
                                                                              _element@21_0 =
                                                                                  _tail@19_0,
                                                                              {_head@20_0,
                                                                               _element@21_0}
                                                                          end,
                                                                      _0@22_0;
                                                                  [] -> nil
                                                              end
                                                          end
                                                         of
                                                         _value@25_0 =
                                                             {_item@23_0,
                                                              _rest@24_0} ->
                                                             _0@28_0 = begin
                                                                           _element@26_0 =
                                                                               _mapper@17_0(_item@23_0),
                                                                           _element@27_0 =
                                                                               erlang:setelement(2,
                                                                                                 _self@15_0,
                                                                                                 _rest@24_0),
                                                                           {_element@26_0,
                                                                            _element@27_0}
                                                                       end,
                                                             case _0@28_0 of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_4',
                                                                                           _iter@14_0,
                                                                                           _acc@12_0),
                                                                     [];
                                                                 _value@31_0 =
                                                                     {_item@29_0,
                                                                      _next@30_0} ->
                                                                     '$patina_marker':jump('$patina_label_5',
                                                                                           _next@30_0,
                                                                                           _item@29_0),
                                                                     []
                                                             end;
                                                         nil ->
                                                             case nil of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_4',
                                                                                           _iter@14_0,
                                                                                           _acc@12_0),
                                                                     [];
                                                                 _value@34_0 =
                                                                     {_item@32_0,
                                                                      _next@33_0} ->
                                                                     '$patina_marker':jump('$patina_label_5',
                                                                                           _next@33_0,
                                                                                           _item@32_0),
                                                                     []
                                                             end
                                                     end
                                                 end,
                            _iter@14_1 = _iter@14_0,
                            _acc@12_1 = _acc@12_0,
                            _branch_value@53_0
                    end
            end,
            'main$patina_loop_0'(_iter@14_1, _acc@12_1)
    end.

main() ->
    _strings@0_0 = [<<"tofu"/utf8>>,
                    <<"93"/utf8>>,
                    <<"18"/utf8>>],
    _numbers@58_0 = begin
                        _self@10_0 = begin
                                         _self@3_0 = begin
                                                         _self@1_0 =
                                                             _strings@0_0,
                                                         _self@2_0 = _self@1_0,
                                                         _self@2_0
                                                     end,
                                         _f@9_0 = fun (_s@4_0) ->
                                                          _self@5_0 = _s@4_0,
                                                          _s@6_0 = _self@5_0,
                                                          try _r@7_0 =
                                                                  erlang:binary_to_integer(_s@6_0),
                                                              _0@8_0 = _r@7_0,
                                                              {ok, _0@8_0}
                                                          catch
                                                              error:badarg ->
                                                                  {error,
                                                                   'Elixir.Patina.Core.Int.ParseIntError'}
                                                          end
                                                  end,
                                         {'Elixir.Patina.Core.Iter.Map',
                                          _self@3_0,
                                          _f@9_0}
                                     end,
                        _iter@11_0 = _self@10_0,
                        case [] of
                            {'$patina_label_1', _jump_value@57_0} ->
                                _jump_value@57_0;
                            _ ->
                                _acc@12_0 = [],
                                _iter@14_0 = begin
                                                 _self@13_0 = _iter@11_0,
                                                 _self@13_0
                                             end,
                                _acc@12_1 = 'main$patina_loop_0'(_iter@14_0,
                                                                 _acc@12_0),
                                _0@56_0 = begin
                                              _list@55_0 = begin
                                                               _self@54_0 =
                                                                   _acc@12_1,
                                                               lists:reverse(_self@54_0)
                                                           end,
                                              _list@55_0
                                          end,
                                {ok, _0@56_0}
                        end
                    end,
    io:put_chars(begin
                     _element@60_0 = begin
                                         _element@59_0 = io_lib:format("~ktp",
                                                                       [_numbers@58_0]),
                                         [<<"Results: "/utf8>>, _element@59_0]
                                     end,
                     [_element@60_0]
                 end),
    io:nl(),
    {}.
