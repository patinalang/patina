-file("tests/ui/src/primitives/iter_map_collect.pt", 1).

-module('Elixir.Patina.IterMapCollect').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         doubled/1,
         chained/1,
         range_squares/1,
         chars_to_list/1,
         spaces_to_dashes/1,
         join/1,
         to_map/1,
         mapped_count/1,
         split_on_empty_pattern/1,
         interspersed/1,
         interspersed_count/1,
         join_with_comma/1,
         spaced_chars/1,
         map_then_intersperse/1,
         intersperse_then_map/1,
         intersperse_twice/1,
         intersperse_state_lookalike_atoms/2,
         intersperse_options/1,
         intersperse_without_inlining/1,
         take_interspersed_and_log_mapped/2]).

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

doubled(_xs@0_0) ->
    _self@5_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _f@4_0 = fun (_x@3_0) -> _x@3_0 * 2 end,
                    {'Elixir.Patina.Core.Iter.Map', _self@2_0, _f@4_0}
                end,
    _iter@6_0 = _self@5_0,
    _acc@7_0 = [],
    _iter@9_0 = begin _self@8_0 = _iter@6_0, _self@8_0 end,
    {_iter@9_1, _acc@7_1} = fun _$patina_loop(_iter@9_0,
                                              _acc@7_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@9_2,
                                         _acc@7_2} ->
                                            {_iter@9_2, _acc@7_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@9_1,
                                                 _acc@7_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@9_1,
                                                                          _acc@7_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@30_0,
                                                         _item@31_0} ->
                                                            _iter@9_1 =
                                                                _next@30_0,
                                                            _acc@7_1 =
                                                                [_item@31_0
                                                                 | _acc@7_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@32_0 =
                                                                begin
                                                                    _self@10_0 =
                                                                        _iter@9_0,
                                                                    {'Elixir.Patina.Core.Iter.Map',
                                                                     _iter@11_0,
                                                                     _mapper@12_0} =
                                                                        _self@10_0,
                                                                    case begin
                                                                             _self@13_0 =
                                                                                 _iter@11_0,
                                                                             case
                                                                                 _self@13_0
                                                                                 of
                                                                                 [_head@15_0
                                                                                  | _tail@14_0 =
                                                                                        _] ->
                                                                                     _0@17_0 =
                                                                                         begin
                                                                                             _element@16_0 =
                                                                                                 _tail@14_0,
                                                                                             {_head@15_0,
                                                                                              _element@16_0}
                                                                                         end,
                                                                                     _0@17_0;
                                                                                 [] ->
                                                                                     nil
                                                                             end
                                                                         end
                                                                        of
                                                                        _value@20_0 =
                                                                            {_item@18_0,
                                                                             _rest@19_0} ->
                                                                            _0@23_0 =
                                                                                begin
                                                                                    _element@21_0 =
                                                                                        _mapper@12_0(_item@18_0),
                                                                                    _element@22_0 =
                                                                                        erlang:setelement(2,
                                                                                                          _self@10_0,
                                                                                                          _rest@19_0),
                                                                                    {_element@21_0,
                                                                                     _element@22_0}
                                                                                end,
                                                                            case
                                                                                _0@23_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                _value@26_0 =
                                                                                    {_item@24_0,
                                                                                     _next@25_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@25_0,
                                                                                                          _item@24_0),
                                                                                    []
                                                                            end;
                                                                        nil ->
                                                                            case
                                                                                nil
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                _value@29_0 =
                                                                                    {_item@27_0,
                                                                                     _next@28_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@28_0,
                                                                                                          _item@27_0),
                                                                                    []
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@9_1 =
                                                                _iter@9_0,
                                                            _acc@7_1 = _acc@7_0,
                                                            _branch_value@32_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@9_1, _acc@7_1)
                                    end
                            end(_iter@9_0, _acc@7_0),
    _self@33_0 = _acc@7_1,
    lists:reverse(_self@33_0).

chained(_xs@0_0) ->
    _self@8_0 = begin
                    _self@5_0 = begin
                                    _self@2_0 = begin
                                                    _self@1_0 = _xs@0_0,
                                                    _self@1_0
                                                end,
                                    _f@4_0 = fun (_x@3_0) -> _x@3_0 + 1 end,
                                    {'Elixir.Patina.Core.Iter.Map',
                                     _self@2_0,
                                     _f@4_0}
                                end,
                    _f@7_0 = fun (_x@6_0) -> _x@6_0 * 10 end,
                    {'Elixir.Patina.Core.Iter.Map', _self@5_0, _f@7_0}
                end,
    _iter@9_0 = _self@8_0,
    _acc@10_0 = [],
    _iter@12_0 = begin
                     _self@11_0 = _iter@9_0, _self@11_0
                 end,
    {_iter@12_1, _acc@10_1} = fun _$patina_loop(_iter@12_0,
                                                _acc@10_0) ->
                                      case [] of
                                          {'$patina_label_0',
                                           _iter@12_2,
                                           _acc@10_2} ->
                                              {_iter@12_2, _acc@10_2};
                                          _ ->
                                              case [] of
                                                  {'$patina_label_1',
                                                   _iter@12_1,
                                                   _acc@10_1} ->
                                                      '$patina_marker':jump('$patina_label_0',
                                                                            _iter@12_1,
                                                                            _acc@10_1),
                                                      [];
                                                  _ ->
                                                      case [] of
                                                          {'$patina_label_2',
                                                           _next@42_0,
                                                           _item@43_0} ->
                                                              _iter@12_1 =
                                                                  _next@42_0,
                                                              _acc@10_1 =
                                                                  [_item@43_0
                                                                   | _acc@10_0],
                                                              {};
                                                          _ ->
                                                              _branch_value@44_0 =
                                                                  begin
                                                                      _self@13_0 =
                                                                          _iter@12_0,
                                                                      {'Elixir.Patina.Core.Iter.Map',
                                                                       _iter@14_0,
                                                                       _mapper@15_0} =
                                                                          _self@13_0,
                                                                      case begin
                                                                               _self@16_0 =
                                                                                   _iter@14_0,
                                                                               {'Elixir.Patina.Core.Iter.Map',
                                                                                _iter@17_0,
                                                                                _mapper@18_0} =
                                                                                   _self@16_0,
                                                                               case
                                                                                   begin
                                                                                       _self@19_0 =
                                                                                           _iter@17_0,
                                                                                       case
                                                                                           _self@19_0
                                                                                           of
                                                                                           [_head@21_0
                                                                                            | _tail@20_0 =
                                                                                                  _] ->
                                                                                               _0@23_0 =
                                                                                                   begin
                                                                                                       _element@22_0 =
                                                                                                           _tail@20_0,
                                                                                                       {_head@21_0,
                                                                                                        _element@22_0}
                                                                                                   end,
                                                                                               _0@23_0;
                                                                                           [] ->
                                                                                               nil
                                                                                       end
                                                                                   end
                                                                                   of
                                                                                   _value@26_0 =
                                                                                       {_item@24_0,
                                                                                        _rest@25_0} ->
                                                                                       _0@29_0 =
                                                                                           begin
                                                                                               _element@27_0 =
                                                                                                   _mapper@18_0(_item@24_0),
                                                                                               _element@28_0 =
                                                                                                   erlang:setelement(2,
                                                                                                                     _self@16_0,
                                                                                                                     _rest@25_0),
                                                                                               {_element@27_0,
                                                                                                _element@28_0}
                                                                                           end,
                                                                                       _0@29_0;
                                                                                   nil ->
                                                                                       nil
                                                                               end
                                                                           end
                                                                          of
                                                                          _value@32_0 =
                                                                              {_item@30_0,
                                                                               _rest@31_0} ->
                                                                              _0@35_0 =
                                                                                  begin
                                                                                      _element@33_0 =
                                                                                          _mapper@15_0(_item@30_0),
                                                                                      _element@34_0 =
                                                                                          erlang:setelement(2,
                                                                                                            _self@13_0,
                                                                                                            _rest@31_0),
                                                                                      {_element@33_0,
                                                                                       _element@34_0}
                                                                                  end,
                                                                              case
                                                                                  _0@35_0
                                                                                  of
                                                                                  nil ->
                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                            _iter@12_0,
                                                                                                            _acc@10_0),
                                                                                      [];
                                                                                  _value@38_0 =
                                                                                      {_item@36_0,
                                                                                       _next@37_0} ->
                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                            _next@37_0,
                                                                                                            _item@36_0),
                                                                                      []
                                                                              end;
                                                                          nil ->
                                                                              case
                                                                                  nil
                                                                                  of
                                                                                  nil ->
                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                            _iter@12_0,
                                                                                                            _acc@10_0),
                                                                                      [];
                                                                                  _value@41_0 =
                                                                                      {_item@39_0,
                                                                                       _next@40_0} ->
                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                            _next@40_0,
                                                                                                            _item@39_0),
                                                                                      []
                                                                              end
                                                                      end
                                                                  end,
                                                              _iter@12_1 =
                                                                  _iter@12_0,
                                                              _acc@10_1 =
                                                                  _acc@10_0,
                                                              _branch_value@44_0
                                                      end
                                              end,
                                              _$patina_loop(_iter@12_1,
                                                            _acc@10_1)
                                      end
                              end(_iter@12_0, _acc@10_0),
    _self@45_0 = _acc@10_1,
    lists:reverse(_self@45_0).

range_squares(_n@0_0) ->
    _self@4_0 = begin
                    _self@1_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _n@0_0},
                    _f@3_0 = fun (_x@2_0) -> _x@2_0 * _x@2_0 end,
                    {'Elixir.Patina.Core.Iter.Map', _self@1_0, _f@3_0}
                end,
    _iter@5_0 = _self@4_0,
    _acc@6_0 = [],
    _iter@8_0 = begin _self@7_0 = _iter@5_0, _self@7_0 end,
    {_iter@8_1, _acc@6_1} = fun _$patina_loop(_iter@8_0,
                                              _acc@6_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@8_2,
                                         _acc@6_2} ->
                                            {_iter@8_2, _acc@6_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@8_1,
                                                 _acc@6_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@8_1,
                                                                          _acc@6_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@30_0,
                                                         _item@31_0} ->
                                                            _iter@8_1 =
                                                                _next@30_0,
                                                            _acc@6_1 =
                                                                [_item@31_0
                                                                 | _acc@6_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@32_0 =
                                                                begin
                                                                    _self@9_0 =
                                                                        _iter@8_0,
                                                                    {'Elixir.Patina.Core.Iter.Map',
                                                                     _iter@10_0,
                                                                     _mapper@11_0} =
                                                                        _self@9_0,
                                                                    case begin
                                                                             _self@12_0 =
                                                                                 _iter@10_0,
                                                                             {'Elixir.Patina.Core.Range.Range',
                                                                              _start@13_0,
                                                                              _end@14_0} =
                                                                                 _self@12_0,
                                                                             case
                                                                                 _start@13_0
                                                                                     <
                                                                                     _end@14_0
                                                                                 of
                                                                                 true ->
                                                                                     _0@17_0 =
                                                                                         begin
                                                                                             _element@16_0 =
                                                                                                 begin
                                                                                                     _start@15_0 =
                                                                                                         _start@13_0
                                                                                                             +
                                                                                                             1,
                                                                                                     erlang:setelement(2,
                                                                                                                       _self@12_0,
                                                                                                                       _start@15_0)
                                                                                                 end,
                                                                                             {_start@13_0,
                                                                                              _element@16_0}
                                                                                         end,
                                                                                     _0@17_0;
                                                                                 _ ->
                                                                                     nil
                                                                             end
                                                                         end
                                                                        of
                                                                        _value@20_0 =
                                                                            {_item@18_0,
                                                                             _rest@19_0} ->
                                                                            _0@23_0 =
                                                                                begin
                                                                                    _element@21_0 =
                                                                                        _mapper@11_0(_item@18_0),
                                                                                    _element@22_0 =
                                                                                        erlang:setelement(2,
                                                                                                          _self@9_0,
                                                                                                          _rest@19_0),
                                                                                    {_element@21_0,
                                                                                     _element@22_0}
                                                                                end,
                                                                            case
                                                                                _0@23_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@8_0,
                                                                                                          _acc@6_0),
                                                                                    [];
                                                                                _value@26_0 =
                                                                                    {_item@24_0,
                                                                                     _next@25_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@25_0,
                                                                                                          _item@24_0),
                                                                                    []
                                                                            end;
                                                                        nil ->
                                                                            case
                                                                                nil
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@8_0,
                                                                                                          _acc@6_0),
                                                                                    [];
                                                                                _value@29_0 =
                                                                                    {_item@27_0,
                                                                                     _next@28_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@28_0,
                                                                                                          _item@27_0),
                                                                                    []
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@8_1 =
                                                                _iter@8_0,
                                                            _acc@6_1 = _acc@6_0,
                                                            _branch_value@32_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@8_1, _acc@6_1)
                                    end
                            end(_iter@8_0, _acc@6_0),
    _self@33_0 = _acc@6_1,
    lists:reverse(_self@33_0).

chars_to_list(_s@0_0) ->
    _self@2_0 = begin _self@1_0 = _s@0_0, _self@1_0 end,
    _iter@3_0 = _self@2_0,
    _acc@4_0 = [],
    _iter@6_0 = begin _self@5_0 = _iter@3_0, _self@5_0 end,
    {_iter@6_1, _acc@4_1} = fun _$patina_loop(_iter@6_0,
                                              _acc@4_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@6_2,
                                         _acc@4_2} ->
                                            {_iter@6_2, _acc@4_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@6_1,
                                                 _acc@4_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@6_1,
                                                                          _acc@4_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@18_0,
                                                         _item@19_0} ->
                                                            _iter@6_1 =
                                                                _next@18_0,
                                                            _acc@4_1 =
                                                                [_item@19_0
                                                                 | _acc@4_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@20_0 =
                                                                begin
                                                                    _self@7_0 =
                                                                        _iter@6_0,
                                                                    case
                                                                        _self@7_0
                                                                        of
                                                                        <<_c@8_0/utf8,
                                                                          _rest@9_0/binary>> ->
                                                                            _0@11_0 =
                                                                                begin
                                                                                    _element@10_0 =
                                                                                        _rest@9_0,
                                                                                    {_c@8_0,
                                                                                     _element@10_0}
                                                                                end,
                                                                            case
                                                                                _0@11_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@6_0,
                                                                                                          _acc@4_0),
                                                                                    [];
                                                                                _value@14_0 =
                                                                                    {_item@12_0,
                                                                                     _next@13_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@13_0,
                                                                                                          _item@12_0),
                                                                                    []
                                                                            end;
                                                                        _ ->
                                                                            case
                                                                                nil
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@6_0,
                                                                                                          _acc@4_0),
                                                                                    [];
                                                                                _value@17_0 =
                                                                                    {_item@15_0,
                                                                                     _next@16_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@16_0,
                                                                                                          _item@15_0),
                                                                                    []
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@6_1 =
                                                                _iter@6_0,
                                                            _acc@4_1 = _acc@4_0,
                                                            _branch_value@20_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@6_1, _acc@4_1)
                                    end
                            end(_iter@6_0, _acc@4_0),
    _self@21_0 = _acc@4_1,
    lists:reverse(_self@21_0).

spaces_to_dashes(_s@0_0) ->
    _self@7_0 = begin
                    _self@2_0 = begin _self@1_0 = _s@0_0, _self@1_0 end,
                    _f@6_0 = fun (_c@3_0) ->
                                     case begin
                                              _self@4_0 = _c@3_0,
                                              _c@5_0 = _self@4_0,
                                              (((((((((_c@5_0 >= 9 andalso
                                                           _c@5_0 =< 13
                                                           orelse _c@5_0 =:= 32)
                                                          orelse _c@5_0 =:= 133)
                                                         orelse _c@5_0 =:= 160)
                                                        orelse _c@5_0 =:= 5760)
                                                       orelse
                                                       _c@5_0 >= 8192 andalso
                                                           _c@5_0 =< 8202)
                                                      orelse _c@5_0 =:= 8232)
                                                     orelse _c@5_0 =:= 8233)
                                                    orelse _c@5_0 =:= 8239)
                                                   orelse _c@5_0 =:= 8287)
                                                  orelse _c@5_0 =:= 12288
                                          end
                                         of
                                         true -> $-;
                                         _ -> _c@3_0
                                     end
                             end,
                    {'Elixir.Patina.Core.Iter.Map', _self@2_0, _f@6_0}
                end,
    _iter@8_0 = _self@7_0,
    _chars@39_0 = begin
                      _self@10_0 = begin _self@9_0 = _iter@8_0, _self@9_0 end,
                      _iter@11_0 = _self@10_0,
                      _acc@12_0 = [],
                      _iter@14_0 = begin
                                       _self@13_0 = _iter@11_0, _self@13_0
                                   end,
                      {_iter@14_1, _acc@12_1} = fun _$patina_loop(_iter@14_0,
                                                                  _acc@12_0) ->
                                                        case [] of
                                                            {'$patina_label_0',
                                                             _iter@14_2,
                                                             _acc@12_2} ->
                                                                {_iter@14_2,
                                                                 _acc@12_2};
                                                            _ ->
                                                                case [] of
                                                                    {'$patina_label_1',
                                                                     _iter@14_1,
                                                                     _acc@12_1} ->
                                                                        '$patina_marker':jump('$patina_label_0',
                                                                                              _iter@14_1,
                                                                                              _acc@12_1),
                                                                        [];
                                                                    _ ->
                                                                        case []
                                                                            of
                                                                            {'$patina_label_2',
                                                                             _next@35_0,
                                                                             _item@36_0} ->
                                                                                _iter@14_1 =
                                                                                    _next@35_0,
                                                                                _acc@12_1 =
                                                                                    [_item@36_0
                                                                                     | _acc@12_0],
                                                                                {};
                                                                            _ ->
                                                                                _branch_value@37_0 =
                                                                                    begin
                                                                                        _self@15_0 =
                                                                                            _iter@14_0,
                                                                                        {'Elixir.Patina.Core.Iter.Map',
                                                                                         _iter@16_0,
                                                                                         _mapper@17_0} =
                                                                                            _self@15_0,
                                                                                        case
                                                                                            begin
                                                                                                _self@18_0 =
                                                                                                    _iter@16_0,
                                                                                                case
                                                                                                    _self@18_0
                                                                                                    of
                                                                                                    <<_c@19_0/utf8,
                                                                                                      _rest@20_0/binary>> ->
                                                                                                        _0@22_0 =
                                                                                                            begin
                                                                                                                _element@21_0 =
                                                                                                                    _rest@20_0,
                                                                                                                {_c@19_0,
                                                                                                                 _element@21_0}
                                                                                                            end,
                                                                                                        _0@22_0;
                                                                                                    _ ->
                                                                                                        nil
                                                                                                end
                                                                                            end
                                                                                            of
                                                                                            _value@25_0 =
                                                                                                {_item@23_0,
                                                                                                 _rest@24_0} ->
                                                                                                _0@28_0 =
                                                                                                    begin
                                                                                                        _element@26_0 =
                                                                                                            _mapper@17_0(_item@23_0),
                                                                                                        _element@27_0 =
                                                                                                            erlang:setelement(2,
                                                                                                                              _self@15_0,
                                                                                                                              _rest@24_0),
                                                                                                        {_element@26_0,
                                                                                                         _element@27_0}
                                                                                                    end,
                                                                                                case
                                                                                                    _0@28_0
                                                                                                    of
                                                                                                    nil ->
                                                                                                        '$patina_marker':jump('$patina_label_1',
                                                                                                                              _iter@14_0,
                                                                                                                              _acc@12_0),
                                                                                                        [];
                                                                                                    _value@31_0 =
                                                                                                        {_item@29_0,
                                                                                                         _next@30_0} ->
                                                                                                        '$patina_marker':jump('$patina_label_2',
                                                                                                                              _next@30_0,
                                                                                                                              _item@29_0),
                                                                                                        []
                                                                                                end;
                                                                                            nil ->
                                                                                                case
                                                                                                    nil
                                                                                                    of
                                                                                                    nil ->
                                                                                                        '$patina_marker':jump('$patina_label_1',
                                                                                                                              _iter@14_0,
                                                                                                                              _acc@12_0),
                                                                                                        [];
                                                                                                    _value@34_0 =
                                                                                                        {_item@32_0,
                                                                                                         _next@33_0} ->
                                                                                                        '$patina_marker':jump('$patina_label_2',
                                                                                                                              _next@33_0,
                                                                                                                              _item@32_0),
                                                                                                        []
                                                                                                end
                                                                                        end
                                                                                    end,
                                                                                _iter@14_1 =
                                                                                    _iter@14_0,
                                                                                _acc@12_1 =
                                                                                    _acc@12_0,
                                                                                _branch_value@37_0
                                                                        end
                                                                end,
                                                                _$patina_loop(_iter@14_1,
                                                                              _acc@12_1)
                                                        end
                                                end(_iter@14_0, _acc@12_0),
                      _self@38_0 = _acc@12_1,
                      lists:reverse(_self@38_0)
                  end,
    unicode:characters_to_binary(_chars@39_0).

join(_parts@0_0) ->
    _self@2_0 = begin _self@1_0 = _parts@0_0, _self@1_0 end,
    _iter@3_0 = _self@2_0,
    _parts@25_0 = begin
                      _self@5_0 = begin _self@4_0 = _iter@3_0, _self@4_0 end,
                      _iter@6_0 = _self@5_0,
                      _acc@7_0 = [],
                      _iter@9_0 = begin _self@8_0 = _iter@6_0, _self@8_0 end,
                      {_iter@9_1, _acc@7_1} = fun _$patina_loop(_iter@9_0,
                                                                _acc@7_0) ->
                                                      case [] of
                                                          {'$patina_label_0',
                                                           _iter@9_2,
                                                           _acc@7_2} ->
                                                              {_iter@9_2,
                                                               _acc@7_2};
                                                          _ ->
                                                              case [] of
                                                                  {'$patina_label_1',
                                                                   _iter@9_1,
                                                                   _acc@7_1} ->
                                                                      '$patina_marker':jump('$patina_label_0',
                                                                                            _iter@9_1,
                                                                                            _acc@7_1),
                                                                      [];
                                                                  _ ->
                                                                      case [] of
                                                                          {'$patina_label_2',
                                                                           _next@21_0,
                                                                           _item@22_0} ->
                                                                              _iter@9_1 =
                                                                                  _next@21_0,
                                                                              _acc@7_1 =
                                                                                  [_item@22_0
                                                                                   | _acc@7_0],
                                                                              {};
                                                                          _ ->
                                                                              _branch_value@23_0 =
                                                                                  begin
                                                                                      _self@10_0 =
                                                                                          _iter@9_0,
                                                                                      case
                                                                                          _self@10_0
                                                                                          of
                                                                                          [_head@12_0
                                                                                           | _tail@11_0 =
                                                                                                 _] ->
                                                                                              _0@14_0 =
                                                                                                  begin
                                                                                                      _element@13_0 =
                                                                                                          _tail@11_0,
                                                                                                      {_head@12_0,
                                                                                                       _element@13_0}
                                                                                                  end,
                                                                                              case
                                                                                                  _0@14_0
                                                                                                  of
                                                                                                  nil ->
                                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                                            _iter@9_0,
                                                                                                                            _acc@7_0),
                                                                                                      [];
                                                                                                  _value@17_0 =
                                                                                                      {_item@15_0,
                                                                                                       _next@16_0} ->
                                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                                            _next@16_0,
                                                                                                                            _item@15_0),
                                                                                                      []
                                                                                              end;
                                                                                          [] ->
                                                                                              case
                                                                                                  nil
                                                                                                  of
                                                                                                  nil ->
                                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                                            _iter@9_0,
                                                                                                                            _acc@7_0),
                                                                                                      [];
                                                                                                  _value@20_0 =
                                                                                                      {_item@18_0,
                                                                                                       _next@19_0} ->
                                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                                            _next@19_0,
                                                                                                                            _item@18_0),
                                                                                                      []
                                                                                              end
                                                                                      end
                                                                                  end,
                                                                              _iter@9_1 =
                                                                                  _iter@9_0,
                                                                              _acc@7_1 =
                                                                                  _acc@7_0,
                                                                              _branch_value@23_0
                                                                      end
                                                              end,
                                                              _$patina_loop(_iter@9_1,
                                                                            _acc@7_1)
                                                      end
                                              end(_iter@9_0, _acc@7_0),
                      _self@24_0 = _acc@7_1,
                      lists:reverse(_self@24_0)
                  end,
    erlang:iolist_to_binary(_parts@25_0).

to_map(_xs@0_0) ->
    _self@6_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _f@5_0 = fun (_x@3_0) ->
                                     _element@4_0 = _x@3_0 * _x@3_0,
                                     {_x@3_0, _element@4_0}
                             end,
                    {'Elixir.Patina.Core.Iter.Map', _self@2_0, _f@5_0}
                end,
    _iter@7_0 = _self@6_0,
    _entries@38_0 = begin
                        _self@9_0 = begin _self@8_0 = _iter@7_0, _self@8_0 end,
                        _iter@10_0 = _self@9_0,
                        _acc@11_0 = [],
                        _iter@13_0 = begin
                                         _self@12_0 = _iter@10_0, _self@12_0
                                     end,
                        {_iter@13_1, _acc@11_1} = fun _$patina_loop(_iter@13_0,
                                                                    _acc@11_0) ->
                                                          case [] of
                                                              {'$patina_label_0',
                                                               _iter@13_2,
                                                               _acc@11_2} ->
                                                                  {_iter@13_2,
                                                                   _acc@11_2};
                                                              _ ->
                                                                  case [] of
                                                                      {'$patina_label_1',
                                                                       _iter@13_1,
                                                                       _acc@11_1} ->
                                                                          '$patina_marker':jump('$patina_label_0',
                                                                                                _iter@13_1,
                                                                                                _acc@11_1),
                                                                          [];
                                                                      _ ->
                                                                          case
                                                                              []
                                                                              of
                                                                              {'$patina_label_2',
                                                                               _next@34_0,
                                                                               _item@35_0} ->
                                                                                  _iter@13_1 =
                                                                                      _next@34_0,
                                                                                  _acc@11_1 =
                                                                                      [_item@35_0
                                                                                       | _acc@11_0],
                                                                                  {};
                                                                              _ ->
                                                                                  _branch_value@36_0 =
                                                                                      begin
                                                                                          _self@14_0 =
                                                                                              _iter@13_0,
                                                                                          {'Elixir.Patina.Core.Iter.Map',
                                                                                           _iter@15_0,
                                                                                           _mapper@16_0} =
                                                                                              _self@14_0,
                                                                                          case
                                                                                              begin
                                                                                                  _self@17_0 =
                                                                                                      _iter@15_0,
                                                                                                  case
                                                                                                      _self@17_0
                                                                                                      of
                                                                                                      [_head@19_0
                                                                                                       | _tail@18_0 =
                                                                                                             _] ->
                                                                                                          _0@21_0 =
                                                                                                              begin
                                                                                                                  _element@20_0 =
                                                                                                                      _tail@18_0,
                                                                                                                  {_head@19_0,
                                                                                                                   _element@20_0}
                                                                                                              end,
                                                                                                          _0@21_0;
                                                                                                      [] ->
                                                                                                          nil
                                                                                                  end
                                                                                              end
                                                                                              of
                                                                                              _value@24_0 =
                                                                                                  {_item@22_0,
                                                                                                   _rest@23_0} ->
                                                                                                  _0@27_0 =
                                                                                                      begin
                                                                                                          _element@25_0 =
                                                                                                              _mapper@16_0(_item@22_0),
                                                                                                          _element@26_0 =
                                                                                                              erlang:setelement(2,
                                                                                                                                _self@14_0,
                                                                                                                                _rest@23_0),
                                                                                                          {_element@25_0,
                                                                                                           _element@26_0}
                                                                                                      end,
                                                                                                  case
                                                                                                      _0@27_0
                                                                                                      of
                                                                                                      nil ->
                                                                                                          '$patina_marker':jump('$patina_label_1',
                                                                                                                                _iter@13_0,
                                                                                                                                _acc@11_0),
                                                                                                          [];
                                                                                                      _value@30_0 =
                                                                                                          {_item@28_0,
                                                                                                           _next@29_0} ->
                                                                                                          '$patina_marker':jump('$patina_label_2',
                                                                                                                                _next@29_0,
                                                                                                                                _item@28_0),
                                                                                                          []
                                                                                                  end;
                                                                                              nil ->
                                                                                                  case
                                                                                                      nil
                                                                                                      of
                                                                                                      nil ->
                                                                                                          '$patina_marker':jump('$patina_label_1',
                                                                                                                                _iter@13_0,
                                                                                                                                _acc@11_0),
                                                                                                          [];
                                                                                                      _value@33_0 =
                                                                                                          {_item@31_0,
                                                                                                           _next@32_0} ->
                                                                                                          '$patina_marker':jump('$patina_label_2',
                                                                                                                                _next@32_0,
                                                                                                                                _item@31_0),
                                                                                                          []
                                                                                                  end
                                                                                          end
                                                                                      end,
                                                                                  _iter@13_1 =
                                                                                      _iter@13_0,
                                                                                  _acc@11_1 =
                                                                                      _acc@11_0,
                                                                                  _branch_value@36_0
                                                                          end
                                                                  end,
                                                                  _$patina_loop(_iter@13_1,
                                                                                _acc@11_1)
                                                          end
                                                  end(_iter@13_0, _acc@11_0),
                        _self@37_0 = _acc@11_1,
                        lists:reverse(_self@37_0)
                    end,
    maps:from_list(_entries@38_0).

mapped_count(_xs@0_0) ->
    _self@5_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _f@4_0 = fun (_x@3_0) -> _x@3_0 + 1 end,
                    {'Elixir.Patina.Core.Iter.Map', _self@2_0, _f@4_0}
                end,
    _cnt@6_0 = 0,
    _iter@8_0 = begin _self@7_0 = _self@5_0, _self@7_0 end,
    {_iter@8_1, _cnt@6_1} = fun _$patina_loop(_iter@8_0,
                                              _cnt@6_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@8_2,
                                         _cnt@6_2} ->
                                            {_iter@8_2, _cnt@6_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@8_1,
                                                 _cnt@6_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@8_1,
                                                                          _cnt@6_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@27_0} ->
                                                            _iter@8_1 =
                                                                _next@27_0,
                                                            _cnt@6_1 = _cnt@6_0
                                                                           + 1,
                                                            {};
                                                        _ ->
                                                            _branch_value@28_0 =
                                                                begin
                                                                    _self@9_0 =
                                                                        _iter@8_0,
                                                                    {'Elixir.Patina.Core.Iter.Map',
                                                                     _iter@10_0,
                                                                     _mapper@11_0} =
                                                                        _self@9_0,
                                                                    case begin
                                                                             _self@12_0 =
                                                                                 _iter@10_0,
                                                                             case
                                                                                 _self@12_0
                                                                                 of
                                                                                 [_head@14_0
                                                                                  | _tail@13_0 =
                                                                                        _] ->
                                                                                     _0@16_0 =
                                                                                         begin
                                                                                             _element@15_0 =
                                                                                                 _tail@13_0,
                                                                                             {_head@14_0,
                                                                                              _element@15_0}
                                                                                         end,
                                                                                     _0@16_0;
                                                                                 [] ->
                                                                                     nil
                                                                             end
                                                                         end
                                                                        of
                                                                        _value@19_0 =
                                                                            {_item@17_0,
                                                                             _rest@18_0} ->
                                                                            _0@22_0 =
                                                                                begin
                                                                                    _element@20_0 =
                                                                                        _mapper@11_0(_item@17_0),
                                                                                    _element@21_0 =
                                                                                        erlang:setelement(2,
                                                                                                          _self@9_0,
                                                                                                          _rest@18_0),
                                                                                    {_element@20_0,
                                                                                     _element@21_0}
                                                                                end,
                                                                            case
                                                                                _0@22_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@8_0,
                                                                                                          _cnt@6_0),
                                                                                    [];
                                                                                _value@24_0 =
                                                                                    {_,
                                                                                     _next@23_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@23_0),
                                                                                    []
                                                                            end;
                                                                        nil ->
                                                                            case
                                                                                nil
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@8_0,
                                                                                                          _cnt@6_0),
                                                                                    [];
                                                                                _value@26_0 =
                                                                                    {_,
                                                                                     _next@25_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@25_0),
                                                                                    []
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@8_1 =
                                                                _iter@8_0,
                                                            _cnt@6_1 = _cnt@6_0,
                                                            _branch_value@28_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@8_1, _cnt@6_1)
                                    end
                            end(_iter@8_0, _cnt@6_0),
    _cnt@6_1.

split_on_empty_pattern(_s@0_0) ->
    _self@1_0 = _s@0_0,
    _pattern@2_0 = <<""/utf8>>,
    _self@3_0 = _pattern@2_0,
    _subject@4_0 = _self@1_0,
    case [] of
        {'$patina_label_0', _jump_value@45_0} ->
            _jump_value@45_0;
        _ ->
            _pattern@8_0 = begin
                               _self@5_0 = _self@3_0,
                               _s@6_0 = _self@5_0,
                               case _s@6_0 of
                                   <<""/utf8>> ->
                                       'Elixir.Patina.Core.Pattern.ErlStringPattern.Empty';
                                   _s@7_0 -> _s@7_0
                               end
                           end,
            case _pattern@8_0 of
                'Elixir.Patina.Core.Pattern.ErlStringPattern.Empty' ->
                    _jump_value@43_0 =
                        'Elixir.Patina.Core.List':concat(begin
                                                             _tail@42_0 = begin
                                                                              _self@13_0 =
                                                                                  begin
                                                                                      _self@10_0 =
                                                                                          begin
                                                                                              _self@9_0 =
                                                                                                  _subject@4_0,
                                                                                              _self@9_0
                                                                                          end,
                                                                                      _f@12_0 =
                                                                                          fun
                                                                                              (_c@11_0) ->
                                                                                                  <<_c@11_0/utf8>>
                                                                                          end,
                                                                                      {'Elixir.Patina.Core.Iter.Map',
                                                                                       _self@10_0,
                                                                                       _f@12_0}
                                                                                  end,
                                                                              _iter@14_0 =
                                                                                  _self@13_0,
                                                                              _acc@15_0 =
                                                                                  [],
                                                                              _iter@17_0 =
                                                                                  begin
                                                                                      _self@16_0 =
                                                                                          _iter@14_0,
                                                                                      _self@16_0
                                                                                  end,
                                                                              {_iter@17_1,
                                                                               _acc@15_1} =
                                                                                  fun
                                                                                      _$patina_loop(_iter@17_0,
                                                                                                    _acc@15_0) ->
                                                                                          case
                                                                                              []
                                                                                              of
                                                                                              {'$patina_label_1',
                                                                                               _iter@17_2,
                                                                                               _acc@15_2} ->
                                                                                                  {_iter@17_2,
                                                                                                   _acc@15_2};
                                                                                              _ ->
                                                                                                  case
                                                                                                      []
                                                                                                      of
                                                                                                      {'$patina_label_2',
                                                                                                       _iter@17_1,
                                                                                                       _acc@15_1} ->
                                                                                                          '$patina_marker':jump('$patina_label_1',
                                                                                                                                _iter@17_1,
                                                                                                                                _acc@15_1),
                                                                                                          [];
                                                                                                      _ ->
                                                                                                          case
                                                                                                              []
                                                                                                              of
                                                                                                              {'$patina_label_3',
                                                                                                               _next@38_0,
                                                                                                               _item@39_0} ->
                                                                                                                  _iter@17_1 =
                                                                                                                      _next@38_0,
                                                                                                                  _acc@15_1 =
                                                                                                                      [_item@39_0
                                                                                                                       | _acc@15_0],
                                                                                                                  {};
                                                                                                              _ ->
                                                                                                                  _branch_value@40_0 =
                                                                                                                      begin
                                                                                                                          _self@18_0 =
                                                                                                                              _iter@17_0,
                                                                                                                          {'Elixir.Patina.Core.Iter.Map',
                                                                                                                           _iter@19_0,
                                                                                                                           _mapper@20_0} =
                                                                                                                              _self@18_0,
                                                                                                                          case
                                                                                                                              begin
                                                                                                                                  _self@21_0 =
                                                                                                                                      _iter@19_0,
                                                                                                                                  case
                                                                                                                                      _self@21_0
                                                                                                                                      of
                                                                                                                                      <<_c@22_0/utf8,
                                                                                                                                        _rest@23_0/binary>> ->
                                                                                                                                          _0@25_0 =
                                                                                                                                              begin
                                                                                                                                                  _element@24_0 =
                                                                                                                                                      _rest@23_0,
                                                                                                                                                  {_c@22_0,
                                                                                                                                                   _element@24_0}
                                                                                                                                              end,
                                                                                                                                          _0@25_0;
                                                                                                                                      _ ->
                                                                                                                                          nil
                                                                                                                                  end
                                                                                                                              end
                                                                                                                              of
                                                                                                                              _value@28_0 =
                                                                                                                                  {_item@26_0,
                                                                                                                                   _rest@27_0} ->
                                                                                                                                  _0@31_0 =
                                                                                                                                      begin
                                                                                                                                          _element@29_0 =
                                                                                                                                              _mapper@20_0(_item@26_0),
                                                                                                                                          _element@30_0 =
                                                                                                                                              erlang:setelement(2,
                                                                                                                                                                _self@18_0,
                                                                                                                                                                _rest@27_0),
                                                                                                                                          {_element@29_0,
                                                                                                                                           _element@30_0}
                                                                                                                                      end,
                                                                                                                                  case
                                                                                                                                      _0@31_0
                                                                                                                                      of
                                                                                                                                      nil ->
                                                                                                                                          '$patina_marker':jump('$patina_label_2',
                                                                                                                                                                _iter@17_0,
                                                                                                                                                                _acc@15_0),
                                                                                                                                          [];
                                                                                                                                      _value@34_0 =
                                                                                                                                          {_item@32_0,
                                                                                                                                           _next@33_0} ->
                                                                                                                                          '$patina_marker':jump('$patina_label_3',
                                                                                                                                                                _next@33_0,
                                                                                                                                                                _item@32_0),
                                                                                                                                          []
                                                                                                                                  end;
                                                                                                                              nil ->
                                                                                                                                  case
                                                                                                                                      nil
                                                                                                                                      of
                                                                                                                                      nil ->
                                                                                                                                          '$patina_marker':jump('$patina_label_2',
                                                                                                                                                                _iter@17_0,
                                                                                                                                                                _acc@15_0),
                                                                                                                                          [];
                                                                                                                                      _value@37_0 =
                                                                                                                                          {_item@35_0,
                                                                                                                                           _next@36_0} ->
                                                                                                                                          '$patina_marker':jump('$patina_label_3',
                                                                                                                                                                _next@36_0,
                                                                                                                                                                _item@35_0),
                                                                                                                                          []
                                                                                                                                  end
                                                                                                                          end
                                                                                                                      end,
                                                                                                                  _iter@17_1 =
                                                                                                                      _iter@17_0,
                                                                                                                  _acc@15_1 =
                                                                                                                      _acc@15_0,
                                                                                                                  _branch_value@40_0
                                                                                                          end
                                                                                                  end,
                                                                                                  _$patina_loop(_iter@17_1,
                                                                                                                _acc@15_1)
                                                                                          end
                                                                                  end(_iter@17_0,
                                                                                      _acc@15_0),
                                                                              _self@41_0 =
                                                                                  _acc@15_1,
                                                                              lists:reverse(_self@41_0)
                                                                          end,
                                                             [<<""/utf8>>
                                                              | _tail@42_0]
                                                         end,
                                                         [<<""/utf8>>]),
                    '$patina_marker':jump('$patina_label_0',
                                          _jump_value@43_0),
                    [];
                _ -> {}
            end,
            _r@44_0 = binary:split(_subject@4_0,
                                   _pattern@8_0,
                                   [global]),
            _r@44_0
    end.

interspersed(_xs@0_0) ->
    _self@4_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _separator@3_0 = 0,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@2_0,
                     _separator@3_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@5_0 = _self@4_0,
    _acc@6_0 = [],
    _iter@8_0 = begin _self@7_0 = _iter@5_0, _self@7_0 end,
    {_iter@8_1, _acc@6_1} = fun _$patina_loop(_iter@8_0,
                                              _acc@6_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@8_2,
                                         _acc@6_2} ->
                                            {_iter@8_2, _acc@6_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@8_1,
                                                 _acc@6_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@8_1,
                                                                          _acc@6_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@53_0,
                                                         _item@54_0} ->
                                                            _iter@8_1 =
                                                                _next@53_0,
                                                            _acc@6_1 =
                                                                [_item@54_0
                                                                 | _acc@6_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@55_0 =
                                                                begin
                                                                    _self@9_0 =
                                                                        _iter@8_0,
                                                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                                                     _iter@10_0,
                                                                     _separator@11_0,
                                                                     _next@12_0} =
                                                                        _self@9_0,
                                                                    case
                                                                        _next@12_0
                                                                        of
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                            case
                                                                                begin
                                                                                    _self@13_0 =
                                                                                        _iter@10_0,
                                                                                    case
                                                                                        _self@13_0
                                                                                        of
                                                                                        [_head@15_0
                                                                                         | _tail@14_0 =
                                                                                               _] ->
                                                                                            _0@17_0 =
                                                                                                begin
                                                                                                    _element@16_0 =
                                                                                                        _tail@14_0,
                                                                                                    {_head@15_0,
                                                                                                     _element@16_0}
                                                                                                end,
                                                                                            _0@17_0;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                _value@20_0 =
                                                                                    {_item@18_0,
                                                                                     _rest@19_0} ->
                                                                                    _0@22_0 =
                                                                                        begin
                                                                                            _element@21_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@9_0,
                                                                                                                                    _rest@19_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@18_0,
                                                                                             _element@21_0}
                                                                                        end,
                                                                                    case
                                                                                        _0@22_0
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@8_0,
                                                                                                                  _acc@6_0),
                                                                                            [];
                                                                                        _value@25_0 =
                                                                                            {_item@23_0,
                                                                                             _next@24_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@24_0,
                                                                                                                  _item@23_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@8_0,
                                                                                                                  _acc@6_0),
                                                                                            [];
                                                                                        _value@28_0 =
                                                                                            {_item@26_0,
                                                                                             _next@27_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            []
                                                                                    end
                                                                            end;
                                                                        _value@30_0 =
                                                                            _item@29_0
                                                                            when
                                                                              erlang:is_integer(_value@30_0) ->
                                                                            _0@32_0 =
                                                                                begin
                                                                                    _element@31_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@9_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@29_0,
                                                                                     _element@31_0}
                                                                                end,
                                                                            case
                                                                                _0@32_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@8_0,
                                                                                                          _acc@6_0),
                                                                                    [];
                                                                                _value@35_0 =
                                                                                    {_item@33_0,
                                                                                     _next@34_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@34_0,
                                                                                                          _item@33_0),
                                                                                    []
                                                                            end;
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                            case
                                                                                begin
                                                                                    _self@36_0 =
                                                                                        _iter@10_0,
                                                                                    case
                                                                                        _self@36_0
                                                                                        of
                                                                                        [_head@38_0
                                                                                         | _tail@37_0 =
                                                                                               _] ->
                                                                                            _0@40_0 =
                                                                                                begin
                                                                                                    _element@39_0 =
                                                                                                        _tail@37_0,
                                                                                                    {_head@38_0,
                                                                                                     _element@39_0}
                                                                                                end,
                                                                                            _0@40_0;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                _value@43_0 =
                                                                                    {_item@41_0,
                                                                                     _rest@42_0} ->
                                                                                    _0@46_0 =
                                                                                        begin
                                                                                            _element@45_0 =
                                                                                                begin
                                                                                                    _next@44_0 =
                                                                                                        _item@41_0,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@9_0,
                                                                                                                                        _rest@42_0),
                                                                                                                      _next@44_0)
                                                                                                end,
                                                                                            {_separator@11_0,
                                                                                             _element@45_0}
                                                                                        end,
                                                                                    case
                                                                                        _0@46_0
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@8_0,
                                                                                                                  _acc@6_0),
                                                                                            [];
                                                                                        _value@49_0 =
                                                                                            {_item@47_0,
                                                                                             _next@48_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@48_0,
                                                                                                                  _item@47_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@8_0,
                                                                                                                  _acc@6_0),
                                                                                            [];
                                                                                        _value@52_0 =
                                                                                            {_item@50_0,
                                                                                             _next@51_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@51_0,
                                                                                                                  _item@50_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@8_1 =
                                                                _iter@8_0,
                                                            _acc@6_1 = _acc@6_0,
                                                            _branch_value@55_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@8_1, _acc@6_1)
                                    end
                            end(_iter@8_0, _acc@6_0),
    _self@56_0 = _acc@6_1,
    lists:reverse(_self@56_0).

interspersed_count(_xs@0_0) ->
    _self@4_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _separator@3_0 = 0,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@2_0,
                     _separator@3_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _cnt@5_0 = 0,
    _iter@7_0 = begin _self@6_0 = _self@4_0, _self@6_0 end,
    {_iter@7_1, _cnt@5_1} = fun _$patina_loop(_iter@7_0,
                                              _cnt@5_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@7_2,
                                         _cnt@5_2} ->
                                            {_iter@7_2, _cnt@5_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@7_1,
                                                 _cnt@5_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@7_1,
                                                                          _cnt@5_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@47_0} ->
                                                            _iter@7_1 =
                                                                _next@47_0,
                                                            _cnt@5_1 = _cnt@5_0
                                                                           + 1,
                                                            {};
                                                        _ ->
                                                            _branch_value@48_0 =
                                                                begin
                                                                    _self@8_0 =
                                                                        _iter@7_0,
                                                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                                                     _iter@9_0,
                                                                     _separator@10_0,
                                                                     _next@11_0} =
                                                                        _self@8_0,
                                                                    case
                                                                        _next@11_0
                                                                        of
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                            case
                                                                                begin
                                                                                    _self@12_0 =
                                                                                        _iter@9_0,
                                                                                    case
                                                                                        _self@12_0
                                                                                        of
                                                                                        [_head@14_0
                                                                                         | _tail@13_0 =
                                                                                               _] ->
                                                                                            _0@16_0 =
                                                                                                begin
                                                                                                    _element@15_0 =
                                                                                                        _tail@13_0,
                                                                                                    {_head@14_0,
                                                                                                     _element@15_0}
                                                                                                end,
                                                                                            _0@16_0;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                _value@19_0 =
                                                                                    {_item@17_0,
                                                                                     _rest@18_0} ->
                                                                                    _0@21_0 =
                                                                                        begin
                                                                                            _element@20_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@8_0,
                                                                                                                                    _rest@18_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@17_0,
                                                                                             _element@20_0}
                                                                                        end,
                                                                                    case
                                                                                        _0@21_0
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@7_0,
                                                                                                                  _cnt@5_0),
                                                                                            [];
                                                                                        _value@23_0 =
                                                                                            {_,
                                                                                             _next@22_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@22_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@7_0,
                                                                                                                  _cnt@5_0),
                                                                                            [];
                                                                                        _value@25_0 =
                                                                                            {_,
                                                                                             _next@24_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@24_0),
                                                                                            []
                                                                                    end
                                                                            end;
                                                                        _value@27_0 =
                                                                            _item@26_0
                                                                            when
                                                                              erlang:is_integer(_value@27_0) ->
                                                                            _0@29_0 =
                                                                                begin
                                                                                    _element@28_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@8_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@26_0,
                                                                                     _element@28_0}
                                                                                end,
                                                                            case
                                                                                _0@29_0
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@7_0,
                                                                                                          _cnt@5_0),
                                                                                    [];
                                                                                _value@31_0 =
                                                                                    {_,
                                                                                     _next@30_0} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@30_0),
                                                                                    []
                                                                            end;
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                            case
                                                                                begin
                                                                                    _self@32_0 =
                                                                                        _iter@9_0,
                                                                                    case
                                                                                        _self@32_0
                                                                                        of
                                                                                        [_head@34_0
                                                                                         | _tail@33_0 =
                                                                                               _] ->
                                                                                            _0@36_0 =
                                                                                                begin
                                                                                                    _element@35_0 =
                                                                                                        _tail@33_0,
                                                                                                    {_head@34_0,
                                                                                                     _element@35_0}
                                                                                                end,
                                                                                            _0@36_0;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                _value@39_0 =
                                                                                    {_item@37_0,
                                                                                     _rest@38_0} ->
                                                                                    _0@42_0 =
                                                                                        begin
                                                                                            _element@41_0 =
                                                                                                begin
                                                                                                    _next@40_0 =
                                                                                                        _item@37_0,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@8_0,
                                                                                                                                        _rest@38_0),
                                                                                                                      _next@40_0)
                                                                                                end,
                                                                                            {_separator@10_0,
                                                                                             _element@41_0}
                                                                                        end,
                                                                                    case
                                                                                        _0@42_0
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@7_0,
                                                                                                                  _cnt@5_0),
                                                                                            [];
                                                                                        _value@44_0 =
                                                                                            {_,
                                                                                             _next@43_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@43_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@7_0,
                                                                                                                  _cnt@5_0),
                                                                                            [];
                                                                                        _value@46_0 =
                                                                                            {_,
                                                                                             _next@45_0} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@45_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@7_1 =
                                                                _iter@7_0,
                                                            _cnt@5_1 = _cnt@5_0,
                                                            _branch_value@48_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@7_1, _cnt@5_1)
                                    end
                            end(_iter@7_0, _cnt@5_0),
    _cnt@5_1.

join_with_comma(_parts@0_0) ->
    _self@4_0 = begin
                    _self@2_0 = begin _self@1_0 = _parts@0_0, _self@1_0 end,
                    _separator@3_0 = <<", "/utf8>>,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@2_0,
                     _separator@3_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@5_0 = _self@4_0,
    _parts@60_0 = begin
                      _self@7_0 = begin _self@6_0 = _iter@5_0, _self@6_0 end,
                      _iter@8_0 = _self@7_0,
                      _acc@9_0 = [],
                      _iter@11_0 = begin
                                       _self@10_0 = _iter@8_0, _self@10_0
                                   end,
                      {_iter@11_1, _acc@9_1} = fun _$patina_loop(_iter@11_0,
                                                                 _acc@9_0) ->
                                                       case [] of
                                                           {'$patina_label_0',
                                                            _iter@11_2,
                                                            _acc@9_2} ->
                                                               {_iter@11_2,
                                                                _acc@9_2};
                                                           _ ->
                                                               case [] of
                                                                   {'$patina_label_1',
                                                                    _iter@11_1,
                                                                    _acc@9_1} ->
                                                                       '$patina_marker':jump('$patina_label_0',
                                                                                             _iter@11_1,
                                                                                             _acc@9_1),
                                                                       [];
                                                                   _ ->
                                                                       case []
                                                                           of
                                                                           {'$patina_label_2',
                                                                            _next@56_0,
                                                                            _item@57_0} ->
                                                                               _iter@11_1 =
                                                                                   _next@56_0,
                                                                               _acc@9_1 =
                                                                                   [_item@57_0
                                                                                    | _acc@9_0],
                                                                               {};
                                                                           _ ->
                                                                               _branch_value@58_0 =
                                                                                   begin
                                                                                       _self@12_0 =
                                                                                           _iter@11_0,
                                                                                       {'Elixir.Patina.Core.Iter.Intersperse',
                                                                                        _iter@13_0,
                                                                                        _separator@14_0,
                                                                                        _next@15_0} =
                                                                                           _self@12_0,
                                                                                       case
                                                                                           _next@15_0
                                                                                           of
                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                               case
                                                                                                   begin
                                                                                                       _self@16_0 =
                                                                                                           _iter@13_0,
                                                                                                       case
                                                                                                           _self@16_0
                                                                                                           of
                                                                                                           [_head@18_0
                                                                                                            | _tail@17_0 =
                                                                                                                  _] ->
                                                                                                               _0@20_0 =
                                                                                                                   begin
                                                                                                                       _element@19_0 =
                                                                                                                           _tail@17_0,
                                                                                                                       {_head@18_0,
                                                                                                                        _element@19_0}
                                                                                                                   end,
                                                                                                               _0@20_0;
                                                                                                           [] ->
                                                                                                               nil
                                                                                                       end
                                                                                                   end
                                                                                                   of
                                                                                                   _value@23_0 =
                                                                                                       {_item@21_0,
                                                                                                        _rest@22_0} ->
                                                                                                       _0@25_0 =
                                                                                                           begin
                                                                                                               _element@24_0 =
                                                                                                                   erlang:setelement(4,
                                                                                                                                     erlang:setelement(2,
                                                                                                                                                       _self@12_0,
                                                                                                                                                       _rest@22_0),
                                                                                                                                     'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                               {_item@21_0,
                                                                                                                _element@24_0}
                                                                                                           end,
                                                                                                       case
                                                                                                           _0@25_0
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@28_0 =
                                                                                                               {_item@26_0,
                                                                                                                _next@27_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@27_0,
                                                                                                                                     _item@26_0),
                                                                                                               []
                                                                                                       end;
                                                                                                   nil ->
                                                                                                       case
                                                                                                           nil
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@31_0 =
                                                                                                               {_item@29_0,
                                                                                                                _next@30_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@30_0,
                                                                                                                                     _item@29_0),
                                                                                                               []
                                                                                                       end
                                                                                               end;
                                                                                           _value@33_0 =
                                                                                               _item@32_0
                                                                                               when
                                                                                                 erlang:is_binary(_value@33_0) ->
                                                                                               _0@35_0 =
                                                                                                   begin
                                                                                                       _element@34_0 =
                                                                                                           erlang:setelement(4,
                                                                                                                             _self@12_0,
                                                                                                                             'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                       {_item@32_0,
                                                                                                        _element@34_0}
                                                                                                   end,
                                                                                               case
                                                                                                   _0@35_0
                                                                                                   of
                                                                                                   nil ->
                                                                                                       '$patina_marker':jump('$patina_label_1',
                                                                                                                             _iter@11_0,
                                                                                                                             _acc@9_0),
                                                                                                       [];
                                                                                                   _value@38_0 =
                                                                                                       {_item@36_0,
                                                                                                        _next@37_0} ->
                                                                                                       '$patina_marker':jump('$patina_label_2',
                                                                                                                             _next@37_0,
                                                                                                                             _item@36_0),
                                                                                                       []
                                                                                               end;
                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                               case
                                                                                                   begin
                                                                                                       _self@39_0 =
                                                                                                           _iter@13_0,
                                                                                                       case
                                                                                                           _self@39_0
                                                                                                           of
                                                                                                           [_head@41_0
                                                                                                            | _tail@40_0 =
                                                                                                                  _] ->
                                                                                                               _0@43_0 =
                                                                                                                   begin
                                                                                                                       _element@42_0 =
                                                                                                                           _tail@40_0,
                                                                                                                       {_head@41_0,
                                                                                                                        _element@42_0}
                                                                                                                   end,
                                                                                                               _0@43_0;
                                                                                                           [] ->
                                                                                                               nil
                                                                                                       end
                                                                                                   end
                                                                                                   of
                                                                                                   _value@46_0 =
                                                                                                       {_item@44_0,
                                                                                                        _rest@45_0} ->
                                                                                                       _0@49_0 =
                                                                                                           begin
                                                                                                               _element@48_0 =
                                                                                                                   begin
                                                                                                                       _next@47_0 =
                                                                                                                           _item@44_0,
                                                                                                                       erlang:setelement(4,
                                                                                                                                         erlang:setelement(2,
                                                                                                                                                           _self@12_0,
                                                                                                                                                           _rest@45_0),
                                                                                                                                         _next@47_0)
                                                                                                                   end,
                                                                                                               {_separator@14_0,
                                                                                                                _element@48_0}
                                                                                                           end,
                                                                                                       case
                                                                                                           _0@49_0
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@52_0 =
                                                                                                               {_item@50_0,
                                                                                                                _next@51_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@51_0,
                                                                                                                                     _item@50_0),
                                                                                                               []
                                                                                                       end;
                                                                                                   nil ->
                                                                                                       case
                                                                                                           nil
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@55_0 =
                                                                                                               {_item@53_0,
                                                                                                                _next@54_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@54_0,
                                                                                                                                     _item@53_0),
                                                                                                               []
                                                                                                       end
                                                                                               end
                                                                                       end
                                                                                   end,
                                                                               _iter@11_1 =
                                                                                   _iter@11_0,
                                                                               _acc@9_1 =
                                                                                   _acc@9_0,
                                                                               _branch_value@58_0
                                                                       end
                                                               end,
                                                               _$patina_loop(_iter@11_1,
                                                                             _acc@9_1)
                                                       end
                                               end(_iter@11_0, _acc@9_0),
                      _self@59_0 = _acc@9_1,
                      lists:reverse(_self@59_0)
                  end,
    erlang:iolist_to_binary(_parts@60_0).

spaced_chars(_s@0_0) ->
    _self@4_0 = begin
                    _self@2_0 = begin _self@1_0 = _s@0_0, _self@1_0 end,
                    _separator@3_0 = $\s,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@2_0,
                     _separator@3_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@5_0 = _self@4_0,
    _chars@60_0 = begin
                      _self@7_0 = begin _self@6_0 = _iter@5_0, _self@6_0 end,
                      _iter@8_0 = _self@7_0,
                      _acc@9_0 = [],
                      _iter@11_0 = begin
                                       _self@10_0 = _iter@8_0, _self@10_0
                                   end,
                      {_iter@11_1, _acc@9_1} = fun _$patina_loop(_iter@11_0,
                                                                 _acc@9_0) ->
                                                       case [] of
                                                           {'$patina_label_0',
                                                            _iter@11_2,
                                                            _acc@9_2} ->
                                                               {_iter@11_2,
                                                                _acc@9_2};
                                                           _ ->
                                                               case [] of
                                                                   {'$patina_label_1',
                                                                    _iter@11_1,
                                                                    _acc@9_1} ->
                                                                       '$patina_marker':jump('$patina_label_0',
                                                                                             _iter@11_1,
                                                                                             _acc@9_1),
                                                                       [];
                                                                   _ ->
                                                                       case []
                                                                           of
                                                                           {'$patina_label_2',
                                                                            _next@56_0,
                                                                            _item@57_0} ->
                                                                               _iter@11_1 =
                                                                                   _next@56_0,
                                                                               _acc@9_1 =
                                                                                   [_item@57_0
                                                                                    | _acc@9_0],
                                                                               {};
                                                                           _ ->
                                                                               _branch_value@58_0 =
                                                                                   begin
                                                                                       _self@12_0 =
                                                                                           _iter@11_0,
                                                                                       {'Elixir.Patina.Core.Iter.Intersperse',
                                                                                        _iter@13_0,
                                                                                        _separator@14_0,
                                                                                        _next@15_0} =
                                                                                           _self@12_0,
                                                                                       case
                                                                                           _next@15_0
                                                                                           of
                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                               case
                                                                                                   begin
                                                                                                       _self@16_0 =
                                                                                                           _iter@13_0,
                                                                                                       case
                                                                                                           _self@16_0
                                                                                                           of
                                                                                                           <<_c@17_0/utf8,
                                                                                                             _rest@18_0/binary>> ->
                                                                                                               _0@20_0 =
                                                                                                                   begin
                                                                                                                       _element@19_0 =
                                                                                                                           _rest@18_0,
                                                                                                                       {_c@17_0,
                                                                                                                        _element@19_0}
                                                                                                                   end,
                                                                                                               _0@20_0;
                                                                                                           _ ->
                                                                                                               nil
                                                                                                       end
                                                                                                   end
                                                                                                   of
                                                                                                   _value@23_0 =
                                                                                                       {_item@21_0,
                                                                                                        _rest@22_0} ->
                                                                                                       _0@25_0 =
                                                                                                           begin
                                                                                                               _element@24_0 =
                                                                                                                   erlang:setelement(4,
                                                                                                                                     erlang:setelement(2,
                                                                                                                                                       _self@12_0,
                                                                                                                                                       _rest@22_0),
                                                                                                                                     'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                               {_item@21_0,
                                                                                                                _element@24_0}
                                                                                                           end,
                                                                                                       case
                                                                                                           _0@25_0
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@28_0 =
                                                                                                               {_item@26_0,
                                                                                                                _next@27_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@27_0,
                                                                                                                                     _item@26_0),
                                                                                                               []
                                                                                                       end;
                                                                                                   nil ->
                                                                                                       case
                                                                                                           nil
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@31_0 =
                                                                                                               {_item@29_0,
                                                                                                                _next@30_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@30_0,
                                                                                                                                     _item@29_0),
                                                                                                               []
                                                                                                       end
                                                                                               end;
                                                                                           _value@33_0 =
                                                                                               _item@32_0
                                                                                               when
                                                                                                 erlang:is_integer(_value@33_0) ->
                                                                                               _0@35_0 =
                                                                                                   begin
                                                                                                       _element@34_0 =
                                                                                                           erlang:setelement(4,
                                                                                                                             _self@12_0,
                                                                                                                             'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                       {_item@32_0,
                                                                                                        _element@34_0}
                                                                                                   end,
                                                                                               case
                                                                                                   _0@35_0
                                                                                                   of
                                                                                                   nil ->
                                                                                                       '$patina_marker':jump('$patina_label_1',
                                                                                                                             _iter@11_0,
                                                                                                                             _acc@9_0),
                                                                                                       [];
                                                                                                   _value@38_0 =
                                                                                                       {_item@36_0,
                                                                                                        _next@37_0} ->
                                                                                                       '$patina_marker':jump('$patina_label_2',
                                                                                                                             _next@37_0,
                                                                                                                             _item@36_0),
                                                                                                       []
                                                                                               end;
                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                               case
                                                                                                   begin
                                                                                                       _self@39_0 =
                                                                                                           _iter@13_0,
                                                                                                       case
                                                                                                           _self@39_0
                                                                                                           of
                                                                                                           <<_c@40_0/utf8,
                                                                                                             _rest@41_0/binary>> ->
                                                                                                               _0@43_0 =
                                                                                                                   begin
                                                                                                                       _element@42_0 =
                                                                                                                           _rest@41_0,
                                                                                                                       {_c@40_0,
                                                                                                                        _element@42_0}
                                                                                                                   end,
                                                                                                               _0@43_0;
                                                                                                           _ ->
                                                                                                               nil
                                                                                                       end
                                                                                                   end
                                                                                                   of
                                                                                                   _value@46_0 =
                                                                                                       {_item@44_0,
                                                                                                        _rest@45_0} ->
                                                                                                       _0@49_0 =
                                                                                                           begin
                                                                                                               _element@48_0 =
                                                                                                                   begin
                                                                                                                       _next@47_0 =
                                                                                                                           _item@44_0,
                                                                                                                       erlang:setelement(4,
                                                                                                                                         erlang:setelement(2,
                                                                                                                                                           _self@12_0,
                                                                                                                                                           _rest@45_0),
                                                                                                                                         _next@47_0)
                                                                                                                   end,
                                                                                                               {_separator@14_0,
                                                                                                                _element@48_0}
                                                                                                           end,
                                                                                                       case
                                                                                                           _0@49_0
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@52_0 =
                                                                                                               {_item@50_0,
                                                                                                                _next@51_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@51_0,
                                                                                                                                     _item@50_0),
                                                                                                               []
                                                                                                       end;
                                                                                                   nil ->
                                                                                                       case
                                                                                                           nil
                                                                                                           of
                                                                                                           nil ->
                                                                                                               '$patina_marker':jump('$patina_label_1',
                                                                                                                                     _iter@11_0,
                                                                                                                                     _acc@9_0),
                                                                                                               [];
                                                                                                           _value@55_0 =
                                                                                                               {_item@53_0,
                                                                                                                _next@54_0} ->
                                                                                                               '$patina_marker':jump('$patina_label_2',
                                                                                                                                     _next@54_0,
                                                                                                                                     _item@53_0),
                                                                                                               []
                                                                                                       end
                                                                                               end
                                                                                       end
                                                                                   end,
                                                                               _iter@11_1 =
                                                                                   _iter@11_0,
                                                                               _acc@9_1 =
                                                                                   _acc@9_0,
                                                                               _branch_value@58_0
                                                                       end
                                                               end,
                                                               _$patina_loop(_iter@11_1,
                                                                             _acc@9_1)
                                                       end
                                               end(_iter@11_0, _acc@9_0),
                      _self@59_0 = _acc@9_1,
                      lists:reverse(_self@59_0)
                  end,
    unicode:characters_to_binary(_chars@60_0).

map_then_intersperse(_xs@0_0) ->
    _self@7_0 = begin
                    _self@5_0 = begin
                                    _self@2_0 = begin
                                                    _self@1_0 = _xs@0_0,
                                                    _self@1_0
                                                end,
                                    _f@4_0 = fun (_x@3_0) -> _x@3_0 * 10 end,
                                    {'Elixir.Patina.Core.Iter.Map',
                                     _self@2_0,
                                     _f@4_0}
                                end,
                    _separator@6_0 = 0,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@5_0,
                     _separator@6_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@8_0 = _self@7_0,
    _acc@9_0 = [],
    _iter@11_0 = begin
                     _self@10_0 = _iter@8_0, _self@10_0
                 end,
    {_iter@11_1, _acc@9_1} = fun _$patina_loop(_iter@11_0,
                                               _acc@9_0) ->
                                     case [] of
                                         {'$patina_label_0',
                                          _iter@11_2,
                                          _acc@9_2} ->
                                             {_iter@11_2, _acc@9_2};
                                         _ ->
                                             case [] of
                                                 {'$patina_label_1',
                                                  _iter@11_1,
                                                  _acc@9_1} ->
                                                     '$patina_marker':jump('$patina_label_0',
                                                                           _iter@11_1,
                                                                           _acc@9_1),
                                                     [];
                                                 _ ->
                                                     case [] of
                                                         {'$patina_label_2',
                                                          _next@74_0,
                                                          _item@75_0} ->
                                                             _iter@11_1 =
                                                                 _next@74_0,
                                                             _acc@9_1 =
                                                                 [_item@75_0
                                                                  | _acc@9_0],
                                                             {};
                                                         _ ->
                                                             _branch_value@76_0 =
                                                                 begin
                                                                     _self@12_0 =
                                                                         _iter@11_0,
                                                                     {'Elixir.Patina.Core.Iter.Intersperse',
                                                                      _iter@13_0,
                                                                      _separator@14_0,
                                                                      _next@15_0} =
                                                                         _self@12_0,
                                                                     case
                                                                         _next@15_0
                                                                         of
                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                             case
                                                                                 begin
                                                                                     _self@16_0 =
                                                                                         _iter@13_0,
                                                                                     {'Elixir.Patina.Core.Iter.Map',
                                                                                      _iter@17_0,
                                                                                      _mapper@18_0} =
                                                                                         _self@16_0,
                                                                                     case
                                                                                         begin
                                                                                             _self@19_0 =
                                                                                                 _iter@17_0,
                                                                                             case
                                                                                                 _self@19_0
                                                                                                 of
                                                                                                 [_head@21_0
                                                                                                  | _tail@20_0 =
                                                                                                        _] ->
                                                                                                     _0@23_0 =
                                                                                                         begin
                                                                                                             _element@22_0 =
                                                                                                                 _tail@20_0,
                                                                                                             {_head@21_0,
                                                                                                              _element@22_0}
                                                                                                         end,
                                                                                                     _0@23_0;
                                                                                                 [] ->
                                                                                                     nil
                                                                                             end
                                                                                         end
                                                                                         of
                                                                                         _value@26_0 =
                                                                                             {_item@24_0,
                                                                                              _rest@25_0} ->
                                                                                             _0@29_0 =
                                                                                                 begin
                                                                                                     _element@27_0 =
                                                                                                         _mapper@18_0(_item@24_0),
                                                                                                     _element@28_0 =
                                                                                                         erlang:setelement(2,
                                                                                                                           _self@16_0,
                                                                                                                           _rest@25_0),
                                                                                                     {_element@27_0,
                                                                                                      _element@28_0}
                                                                                                 end,
                                                                                             _0@29_0;
                                                                                         nil ->
                                                                                             nil
                                                                                     end
                                                                                 end
                                                                                 of
                                                                                 _value@32_0 =
                                                                                     {_item@30_0,
                                                                                      _rest@31_0} ->
                                                                                     _0@34_0 =
                                                                                         begin
                                                                                             _element@33_0 =
                                                                                                 erlang:setelement(4,
                                                                                                                   erlang:setelement(2,
                                                                                                                                     _self@12_0,
                                                                                                                                     _rest@31_0),
                                                                                                                   'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                             {_item@30_0,
                                                                                              _element@33_0}
                                                                                         end,
                                                                                     case
                                                                                         _0@34_0
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@11_0,
                                                                                                                   _acc@9_0),
                                                                                             [];
                                                                                         _value@37_0 =
                                                                                             {_item@35_0,
                                                                                              _next@36_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@36_0,
                                                                                                                   _item@35_0),
                                                                                             []
                                                                                     end;
                                                                                 nil ->
                                                                                     case
                                                                                         nil
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@11_0,
                                                                                                                   _acc@9_0),
                                                                                             [];
                                                                                         _value@40_0 =
                                                                                             {_item@38_0,
                                                                                              _next@39_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@39_0,
                                                                                                                   _item@38_0),
                                                                                             []
                                                                                     end
                                                                             end;
                                                                         _value@42_0 =
                                                                             _item@41_0
                                                                             when
                                                                               erlang:is_integer(_value@42_0) ->
                                                                             _0@44_0 =
                                                                                 begin
                                                                                     _element@43_0 =
                                                                                         erlang:setelement(4,
                                                                                                           _self@12_0,
                                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                     {_item@41_0,
                                                                                      _element@43_0}
                                                                                 end,
                                                                             case
                                                                                 _0@44_0
                                                                                 of
                                                                                 nil ->
                                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                                           _iter@11_0,
                                                                                                           _acc@9_0),
                                                                                     [];
                                                                                 _value@47_0 =
                                                                                     {_item@45_0,
                                                                                      _next@46_0} ->
                                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                                           _next@46_0,
                                                                                                           _item@45_0),
                                                                                     []
                                                                             end;
                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                             case
                                                                                 begin
                                                                                     _self@48_0 =
                                                                                         _iter@13_0,
                                                                                     {'Elixir.Patina.Core.Iter.Map',
                                                                                      _iter@49_0,
                                                                                      _mapper@50_0} =
                                                                                         _self@48_0,
                                                                                     case
                                                                                         begin
                                                                                             _self@51_0 =
                                                                                                 _iter@49_0,
                                                                                             case
                                                                                                 _self@51_0
                                                                                                 of
                                                                                                 [_head@53_0
                                                                                                  | _tail@52_0 =
                                                                                                        _] ->
                                                                                                     _0@55_0 =
                                                                                                         begin
                                                                                                             _element@54_0 =
                                                                                                                 _tail@52_0,
                                                                                                             {_head@53_0,
                                                                                                              _element@54_0}
                                                                                                         end,
                                                                                                     _0@55_0;
                                                                                                 [] ->
                                                                                                     nil
                                                                                             end
                                                                                         end
                                                                                         of
                                                                                         _value@58_0 =
                                                                                             {_item@56_0,
                                                                                              _rest@57_0} ->
                                                                                             _0@61_0 =
                                                                                                 begin
                                                                                                     _element@59_0 =
                                                                                                         _mapper@50_0(_item@56_0),
                                                                                                     _element@60_0 =
                                                                                                         erlang:setelement(2,
                                                                                                                           _self@48_0,
                                                                                                                           _rest@57_0),
                                                                                                     {_element@59_0,
                                                                                                      _element@60_0}
                                                                                                 end,
                                                                                             _0@61_0;
                                                                                         nil ->
                                                                                             nil
                                                                                     end
                                                                                 end
                                                                                 of
                                                                                 _value@64_0 =
                                                                                     {_item@62_0,
                                                                                      _rest@63_0} ->
                                                                                     _0@67_0 =
                                                                                         begin
                                                                                             _element@66_0 =
                                                                                                 begin
                                                                                                     _next@65_0 =
                                                                                                         _item@62_0,
                                                                                                     erlang:setelement(4,
                                                                                                                       erlang:setelement(2,
                                                                                                                                         _self@12_0,
                                                                                                                                         _rest@63_0),
                                                                                                                       _next@65_0)
                                                                                                 end,
                                                                                             {_separator@14_0,
                                                                                              _element@66_0}
                                                                                         end,
                                                                                     case
                                                                                         _0@67_0
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@11_0,
                                                                                                                   _acc@9_0),
                                                                                             [];
                                                                                         _value@70_0 =
                                                                                             {_item@68_0,
                                                                                              _next@69_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@69_0,
                                                                                                                   _item@68_0),
                                                                                             []
                                                                                     end;
                                                                                 nil ->
                                                                                     case
                                                                                         nil
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@11_0,
                                                                                                                   _acc@9_0),
                                                                                             [];
                                                                                         _value@73_0 =
                                                                                             {_item@71_0,
                                                                                              _next@72_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@72_0,
                                                                                                                   _item@71_0),
                                                                                             []
                                                                                     end
                                                                             end
                                                                     end
                                                                 end,
                                                             _iter@11_1 =
                                                                 _iter@11_0,
                                                             _acc@9_1 =
                                                                 _acc@9_0,
                                                             _branch_value@76_0
                                                     end
                                             end,
                                             _$patina_loop(_iter@11_1, _acc@9_1)
                                     end
                             end(_iter@11_0, _acc@9_0),
    _self@77_0 = _acc@9_1,
    lists:reverse(_self@77_0).

intersperse_then_map(_xs@0_0) ->
    _self@7_0 = begin
                    _self@4_0 = begin
                                    _self@2_0 = begin
                                                    _self@1_0 = _xs@0_0,
                                                    _self@1_0
                                                end,
                                    _separator@3_0 = 0,
                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                     _self@2_0,
                                     _separator@3_0,
                                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                                end,
                    _f@6_0 = fun (_x@5_0) -> _x@5_0 + 1 end,
                    {'Elixir.Patina.Core.Iter.Map', _self@4_0, _f@6_0}
                end,
    _iter@8_0 = _self@7_0,
    _acc@9_0 = [],
    _iter@11_0 = begin
                     _self@10_0 = _iter@8_0, _self@10_0
                 end,
    {_iter@11_1, _acc@9_1} = fun _$patina_loop(_iter@11_0,
                                               _acc@9_0) ->
                                     case [] of
                                         {'$patina_label_0',
                                          _iter@11_2,
                                          _acc@9_2} ->
                                             {_iter@11_2, _acc@9_2};
                                         _ ->
                                             case [] of
                                                 {'$patina_label_1',
                                                  _iter@11_1,
                                                  _acc@9_1} ->
                                                     '$patina_marker':jump('$patina_label_0',
                                                                           _iter@11_1,
                                                                           _acc@9_1),
                                                     [];
                                                 _ ->
                                                     case [] of
                                                         {'$patina_label_2',
                                                          _next@56_0,
                                                          _item@57_0} ->
                                                             _iter@11_1 =
                                                                 _next@56_0,
                                                             _acc@9_1 =
                                                                 [_item@57_0
                                                                  | _acc@9_0],
                                                             {};
                                                         _ ->
                                                             _branch_value@58_0 =
                                                                 begin
                                                                     _self@12_0 =
                                                                         _iter@11_0,
                                                                     {'Elixir.Patina.Core.Iter.Map',
                                                                      _iter@13_0,
                                                                      _mapper@14_0} =
                                                                         _self@12_0,
                                                                     case begin
                                                                              _self@15_0 =
                                                                                  _iter@13_0,
                                                                              {'Elixir.Patina.Core.Iter.Intersperse',
                                                                               _iter@16_0,
                                                                               _separator@17_0,
                                                                               _next@18_0} =
                                                                                  _self@15_0,
                                                                              case
                                                                                  _next@18_0
                                                                                  of
                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                      case
                                                                                          begin
                                                                                              _self@19_0 =
                                                                                                  _iter@16_0,
                                                                                              case
                                                                                                  _self@19_0
                                                                                                  of
                                                                                                  [_head@21_0
                                                                                                   | _tail@20_0 =
                                                                                                         _] ->
                                                                                                      _0@23_0 =
                                                                                                          begin
                                                                                                              _element@22_0 =
                                                                                                                  _tail@20_0,
                                                                                                              {_head@21_0,
                                                                                                               _element@22_0}
                                                                                                          end,
                                                                                                      _0@23_0;
                                                                                                  [] ->
                                                                                                      nil
                                                                                              end
                                                                                          end
                                                                                          of
                                                                                          _value@26_0 =
                                                                                              {_item@24_0,
                                                                                               _rest@25_0} ->
                                                                                              _0@28_0 =
                                                                                                  begin
                                                                                                      _element@27_0 =
                                                                                                          erlang:setelement(4,
                                                                                                                            erlang:setelement(2,
                                                                                                                                              _self@15_0,
                                                                                                                                              _rest@25_0),
                                                                                                                            'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                      {_item@24_0,
                                                                                                       _element@27_0}
                                                                                                  end,
                                                                                              _0@28_0;
                                                                                          nil ->
                                                                                              nil
                                                                                      end;
                                                                                  _value@30_0 =
                                                                                      _item@29_0
                                                                                      when
                                                                                        erlang:is_integer(_value@30_0) ->
                                                                                      _0@32_0 =
                                                                                          begin
                                                                                              _element@31_0 =
                                                                                                  erlang:setelement(4,
                                                                                                                    _self@15_0,
                                                                                                                    'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                              {_item@29_0,
                                                                                               _element@31_0}
                                                                                          end,
                                                                                      _0@32_0;
                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                      case
                                                                                          begin
                                                                                              _self@33_0 =
                                                                                                  _iter@16_0,
                                                                                              case
                                                                                                  _self@33_0
                                                                                                  of
                                                                                                  [_head@35_0
                                                                                                   | _tail@34_0 =
                                                                                                         _] ->
                                                                                                      _0@37_0 =
                                                                                                          begin
                                                                                                              _element@36_0 =
                                                                                                                  _tail@34_0,
                                                                                                              {_head@35_0,
                                                                                                               _element@36_0}
                                                                                                          end,
                                                                                                      _0@37_0;
                                                                                                  [] ->
                                                                                                      nil
                                                                                              end
                                                                                          end
                                                                                          of
                                                                                          _value@40_0 =
                                                                                              {_item@38_0,
                                                                                               _rest@39_0} ->
                                                                                              _0@43_0 =
                                                                                                  begin
                                                                                                      _element@42_0 =
                                                                                                          begin
                                                                                                              _next@41_0 =
                                                                                                                  _item@38_0,
                                                                                                              erlang:setelement(4,
                                                                                                                                erlang:setelement(2,
                                                                                                                                                  _self@15_0,
                                                                                                                                                  _rest@39_0),
                                                                                                                                _next@41_0)
                                                                                                          end,
                                                                                                      {_separator@17_0,
                                                                                                       _element@42_0}
                                                                                                  end,
                                                                                              _0@43_0;
                                                                                          nil ->
                                                                                              nil
                                                                                      end
                                                                              end
                                                                          end
                                                                         of
                                                                         _value@46_0 =
                                                                             {_item@44_0,
                                                                              _rest@45_0} ->
                                                                             _0@49_0 =
                                                                                 begin
                                                                                     _element@47_0 =
                                                                                         _mapper@14_0(_item@44_0),
                                                                                     _element@48_0 =
                                                                                         erlang:setelement(2,
                                                                                                           _self@12_0,
                                                                                                           _rest@45_0),
                                                                                     {_element@47_0,
                                                                                      _element@48_0}
                                                                                 end,
                                                                             case
                                                                                 _0@49_0
                                                                                 of
                                                                                 nil ->
                                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                                           _iter@11_0,
                                                                                                           _acc@9_0),
                                                                                     [];
                                                                                 _value@52_0 =
                                                                                     {_item@50_0,
                                                                                      _next@51_0} ->
                                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                                           _next@51_0,
                                                                                                           _item@50_0),
                                                                                     []
                                                                             end;
                                                                         nil ->
                                                                             case
                                                                                 nil
                                                                                 of
                                                                                 nil ->
                                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                                           _iter@11_0,
                                                                                                           _acc@9_0),
                                                                                     [];
                                                                                 _value@55_0 =
                                                                                     {_item@53_0,
                                                                                      _next@54_0} ->
                                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                                           _next@54_0,
                                                                                                           _item@53_0),
                                                                                     []
                                                                             end
                                                                     end
                                                                 end,
                                                             _iter@11_1 =
                                                                 _iter@11_0,
                                                             _acc@9_1 =
                                                                 _acc@9_0,
                                                             _branch_value@58_0
                                                     end
                                             end,
                                             _$patina_loop(_iter@11_1, _acc@9_1)
                                     end
                             end(_iter@11_0, _acc@9_0),
    _self@59_0 = _acc@9_1,
    lists:reverse(_self@59_0).

intersperse_twice(_xs@0_0) ->
    _self@6_0 = begin
                    _self@4_0 = begin
                                    _self@2_0 = begin
                                                    _self@1_0 = _xs@0_0,
                                                    _self@1_0
                                                end,
                                    _separator@3_0 = 0,
                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                     _self@2_0,
                                     _separator@3_0,
                                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                                end,
                    _separator@5_0 = 9,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@4_0,
                     _separator@5_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@7_0 = _self@6_0,
    _acc@8_0 = [],
    _iter@10_0 = begin _self@9_0 = _iter@7_0, _self@9_0 end,
    {_iter@10_1, _acc@8_1} = fun _$patina_loop(_iter@10_0,
                                               _acc@8_0) ->
                                     case [] of
                                         {'$patina_label_0',
                                          _iter@10_2,
                                          _acc@8_2} ->
                                             {_iter@10_2, _acc@8_2};
                                         _ ->
                                             case [] of
                                                 {'$patina_label_1',
                                                  _iter@10_1,
                                                  _acc@8_1} ->
                                                     '$patina_marker':jump('$patina_label_0',
                                                                           _iter@10_1,
                                                                           _acc@8_1),
                                                     [];
                                                 _ ->
                                                     case [] of
                                                         {'$patina_label_2',
                                                          _next@103_0,
                                                          _item@104_0} ->
                                                             _iter@10_1 =
                                                                 _next@103_0,
                                                             _acc@8_1 =
                                                                 [_item@104_0
                                                                  | _acc@8_0],
                                                             {};
                                                         _ ->
                                                             _branch_value@105_0 =
                                                                 begin
                                                                     _self@11_0 =
                                                                         _iter@10_0,
                                                                     {'Elixir.Patina.Core.Iter.Intersperse',
                                                                      _iter@12_0,
                                                                      _separator@13_0,
                                                                      _next@14_0} =
                                                                         _self@11_0,
                                                                     case
                                                                         _next@14_0
                                                                         of
                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                             case
                                                                                 begin
                                                                                     _self@15_0 =
                                                                                         _iter@12_0,
                                                                                     {'Elixir.Patina.Core.Iter.Intersperse',
                                                                                      _iter@16_0,
                                                                                      _separator@17_0,
                                                                                      _next@18_0} =
                                                                                         _self@15_0,
                                                                                     case
                                                                                         _next@18_0
                                                                                         of
                                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                             case
                                                                                                 begin
                                                                                                     _self@19_0 =
                                                                                                         _iter@16_0,
                                                                                                     case
                                                                                                         _self@19_0
                                                                                                         of
                                                                                                         [_head@21_0
                                                                                                          | _tail@20_0 =
                                                                                                                _] ->
                                                                                                             _0@23_0 =
                                                                                                                 begin
                                                                                                                     _element@22_0 =
                                                                                                                         _tail@20_0,
                                                                                                                     {_head@21_0,
                                                                                                                      _element@22_0}
                                                                                                                 end,
                                                                                                             _0@23_0;
                                                                                                         [] ->
                                                                                                             nil
                                                                                                     end
                                                                                                 end
                                                                                                 of
                                                                                                 _value@26_0 =
                                                                                                     {_item@24_0,
                                                                                                      _rest@25_0} ->
                                                                                                     _0@28_0 =
                                                                                                         begin
                                                                                                             _element@27_0 =
                                                                                                                 erlang:setelement(4,
                                                                                                                                   erlang:setelement(2,
                                                                                                                                                     _self@15_0,
                                                                                                                                                     _rest@25_0),
                                                                                                                                   'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                             {_item@24_0,
                                                                                                              _element@27_0}
                                                                                                         end,
                                                                                                     _0@28_0;
                                                                                                 nil ->
                                                                                                     nil
                                                                                             end;
                                                                                         _value@30_0 =
                                                                                             _item@29_0
                                                                                             when
                                                                                               erlang:is_integer(_value@30_0) ->
                                                                                             _0@32_0 =
                                                                                                 begin
                                                                                                     _element@31_0 =
                                                                                                         erlang:setelement(4,
                                                                                                                           _self@15_0,
                                                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                     {_item@29_0,
                                                                                                      _element@31_0}
                                                                                                 end,
                                                                                             _0@32_0;
                                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                             case
                                                                                                 begin
                                                                                                     _self@33_0 =
                                                                                                         _iter@16_0,
                                                                                                     case
                                                                                                         _self@33_0
                                                                                                         of
                                                                                                         [_head@35_0
                                                                                                          | _tail@34_0 =
                                                                                                                _] ->
                                                                                                             _0@37_0 =
                                                                                                                 begin
                                                                                                                     _element@36_0 =
                                                                                                                         _tail@34_0,
                                                                                                                     {_head@35_0,
                                                                                                                      _element@36_0}
                                                                                                                 end,
                                                                                                             _0@37_0;
                                                                                                         [] ->
                                                                                                             nil
                                                                                                     end
                                                                                                 end
                                                                                                 of
                                                                                                 _value@40_0 =
                                                                                                     {_item@38_0,
                                                                                                      _rest@39_0} ->
                                                                                                     _0@43_0 =
                                                                                                         begin
                                                                                                             _element@42_0 =
                                                                                                                 begin
                                                                                                                     _next@41_0 =
                                                                                                                         _item@38_0,
                                                                                                                     erlang:setelement(4,
                                                                                                                                       erlang:setelement(2,
                                                                                                                                                         _self@15_0,
                                                                                                                                                         _rest@39_0),
                                                                                                                                       _next@41_0)
                                                                                                                 end,
                                                                                                             {_separator@17_0,
                                                                                                              _element@42_0}
                                                                                                         end,
                                                                                                     _0@43_0;
                                                                                                 nil ->
                                                                                                     nil
                                                                                             end
                                                                                     end
                                                                                 end
                                                                                 of
                                                                                 _value@46_0 =
                                                                                     {_item@44_0,
                                                                                      _rest@45_0} ->
                                                                                     _0@48_0 =
                                                                                         begin
                                                                                             _element@47_0 =
                                                                                                 erlang:setelement(4,
                                                                                                                   erlang:setelement(2,
                                                                                                                                     _self@11_0,
                                                                                                                                     _rest@45_0),
                                                                                                                   'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                             {_item@44_0,
                                                                                              _element@47_0}
                                                                                         end,
                                                                                     case
                                                                                         _0@48_0
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@10_0,
                                                                                                                   _acc@8_0),
                                                                                             [];
                                                                                         _value@51_0 =
                                                                                             {_item@49_0,
                                                                                              _next@50_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@50_0,
                                                                                                                   _item@49_0),
                                                                                             []
                                                                                     end;
                                                                                 nil ->
                                                                                     case
                                                                                         nil
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@10_0,
                                                                                                                   _acc@8_0),
                                                                                             [];
                                                                                         _value@54_0 =
                                                                                             {_item@52_0,
                                                                                              _next@53_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@53_0,
                                                                                                                   _item@52_0),
                                                                                             []
                                                                                     end
                                                                             end;
                                                                         _value@56_0 =
                                                                             _item@55_0
                                                                             when
                                                                               erlang:is_integer(_value@56_0) ->
                                                                             _0@58_0 =
                                                                                 begin
                                                                                     _element@57_0 =
                                                                                         erlang:setelement(4,
                                                                                                           _self@11_0,
                                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                     {_item@55_0,
                                                                                      _element@57_0}
                                                                                 end,
                                                                             case
                                                                                 _0@58_0
                                                                                 of
                                                                                 nil ->
                                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                                           _iter@10_0,
                                                                                                           _acc@8_0),
                                                                                     [];
                                                                                 _value@61_0 =
                                                                                     {_item@59_0,
                                                                                      _next@60_0} ->
                                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                                           _next@60_0,
                                                                                                           _item@59_0),
                                                                                     []
                                                                             end;
                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                             case
                                                                                 begin
                                                                                     _self@62_0 =
                                                                                         _iter@12_0,
                                                                                     {'Elixir.Patina.Core.Iter.Intersperse',
                                                                                      _iter@63_0,
                                                                                      _separator@64_0,
                                                                                      _next@65_0} =
                                                                                         _self@62_0,
                                                                                     case
                                                                                         _next@65_0
                                                                                         of
                                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                             case
                                                                                                 begin
                                                                                                     _self@66_0 =
                                                                                                         _iter@63_0,
                                                                                                     case
                                                                                                         _self@66_0
                                                                                                         of
                                                                                                         [_head@68_0
                                                                                                          | _tail@67_0 =
                                                                                                                _] ->
                                                                                                             _0@70_0 =
                                                                                                                 begin
                                                                                                                     _element@69_0 =
                                                                                                                         _tail@67_0,
                                                                                                                     {_head@68_0,
                                                                                                                      _element@69_0}
                                                                                                                 end,
                                                                                                             _0@70_0;
                                                                                                         [] ->
                                                                                                             nil
                                                                                                     end
                                                                                                 end
                                                                                                 of
                                                                                                 _value@73_0 =
                                                                                                     {_item@71_0,
                                                                                                      _rest@72_0} ->
                                                                                                     _0@75_0 =
                                                                                                         begin
                                                                                                             _element@74_0 =
                                                                                                                 erlang:setelement(4,
                                                                                                                                   erlang:setelement(2,
                                                                                                                                                     _self@62_0,
                                                                                                                                                     _rest@72_0),
                                                                                                                                   'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                             {_item@71_0,
                                                                                                              _element@74_0}
                                                                                                         end,
                                                                                                     _0@75_0;
                                                                                                 nil ->
                                                                                                     nil
                                                                                             end;
                                                                                         _value@77_0 =
                                                                                             _item@76_0
                                                                                             when
                                                                                               erlang:is_integer(_value@77_0) ->
                                                                                             _0@79_0 =
                                                                                                 begin
                                                                                                     _element@78_0 =
                                                                                                         erlang:setelement(4,
                                                                                                                           _self@62_0,
                                                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                     {_item@76_0,
                                                                                                      _element@78_0}
                                                                                                 end,
                                                                                             _0@79_0;
                                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                             case
                                                                                                 begin
                                                                                                     _self@80_0 =
                                                                                                         _iter@63_0,
                                                                                                     case
                                                                                                         _self@80_0
                                                                                                         of
                                                                                                         [_head@82_0
                                                                                                          | _tail@81_0 =
                                                                                                                _] ->
                                                                                                             _0@84_0 =
                                                                                                                 begin
                                                                                                                     _element@83_0 =
                                                                                                                         _tail@81_0,
                                                                                                                     {_head@82_0,
                                                                                                                      _element@83_0}
                                                                                                                 end,
                                                                                                             _0@84_0;
                                                                                                         [] ->
                                                                                                             nil
                                                                                                     end
                                                                                                 end
                                                                                                 of
                                                                                                 _value@87_0 =
                                                                                                     {_item@85_0,
                                                                                                      _rest@86_0} ->
                                                                                                     _0@90_0 =
                                                                                                         begin
                                                                                                             _element@89_0 =
                                                                                                                 begin
                                                                                                                     _next@88_0 =
                                                                                                                         _item@85_0,
                                                                                                                     erlang:setelement(4,
                                                                                                                                       erlang:setelement(2,
                                                                                                                                                         _self@62_0,
                                                                                                                                                         _rest@86_0),
                                                                                                                                       _next@88_0)
                                                                                                                 end,
                                                                                                             {_separator@64_0,
                                                                                                              _element@89_0}
                                                                                                         end,
                                                                                                     _0@90_0;
                                                                                                 nil ->
                                                                                                     nil
                                                                                             end
                                                                                     end
                                                                                 end
                                                                                 of
                                                                                 _value@93_0 =
                                                                                     {_item@91_0,
                                                                                      _rest@92_0} ->
                                                                                     _0@96_0 =
                                                                                         begin
                                                                                             _element@95_0 =
                                                                                                 begin
                                                                                                     _next@94_0 =
                                                                                                         _item@91_0,
                                                                                                     erlang:setelement(4,
                                                                                                                       erlang:setelement(2,
                                                                                                                                         _self@11_0,
                                                                                                                                         _rest@92_0),
                                                                                                                       _next@94_0)
                                                                                                 end,
                                                                                             {_separator@13_0,
                                                                                              _element@95_0}
                                                                                         end,
                                                                                     case
                                                                                         _0@96_0
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@10_0,
                                                                                                                   _acc@8_0),
                                                                                             [];
                                                                                         _value@99_0 =
                                                                                             {_item@97_0,
                                                                                              _next@98_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@98_0,
                                                                                                                   _item@97_0),
                                                                                             []
                                                                                     end;
                                                                                 nil ->
                                                                                     case
                                                                                         nil
                                                                                         of
                                                                                         nil ->
                                                                                             '$patina_marker':jump('$patina_label_1',
                                                                                                                   _iter@10_0,
                                                                                                                   _acc@8_0),
                                                                                             [];
                                                                                         _value@102_0 =
                                                                                             {_item@100_0,
                                                                                              _next@101_0} ->
                                                                                             '$patina_marker':jump('$patina_label_2',
                                                                                                                   _next@101_0,
                                                                                                                   _item@100_0),
                                                                                             []
                                                                                     end
                                                                             end
                                                                     end
                                                                 end,
                                                             _iter@10_1 =
                                                                 _iter@10_0,
                                                             _acc@8_1 =
                                                                 _acc@8_0,
                                                             _branch_value@105_0
                                                     end
                                             end,
                                             _$patina_loop(_iter@10_1, _acc@8_1)
                                     end
                             end(_iter@10_0, _acc@8_0),
    _self@106_0 = _acc@8_1,
    lists:reverse(_self@106_0).

intersperse_state_lookalike_atoms(_xs@0_0,
                                  _separator@1_0) ->
    _self@5_0 = begin
                    _self@3_0 = begin _self@2_0 = _xs@0_0, _self@2_0 end,
                    _separator@4_0 = _separator@1_0,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@3_0,
                     _separator@4_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@6_0 = _self@5_0,
    _acc@7_0 = [],
    _iter@9_0 = begin _self@8_0 = _iter@6_0, _self@8_0 end,
    {_iter@9_1, _acc@7_1} = fun _$patina_loop(_iter@9_0,
                                              _acc@7_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@9_2,
                                         _acc@7_2} ->
                                            {_iter@9_2, _acc@7_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@9_1,
                                                 _acc@7_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@9_1,
                                                                          _acc@7_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@60_0,
                                                         _item@61_0} ->
                                                            _iter@9_1 =
                                                                _next@60_0,
                                                            _acc@7_1 =
                                                                [_item@61_0
                                                                 | _acc@7_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@62_0 =
                                                                begin
                                                                    _self@10_0 =
                                                                        _iter@9_0,
                                                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                                                     _iter@11_0,
                                                                     _separator@12_0,
                                                                     _next@13_0} =
                                                                        _self@10_0,
                                                                    case
                                                                        _next@13_0
                                                                        of
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                            case
                                                                                begin
                                                                                    _self@14_0 =
                                                                                        _iter@11_0,
                                                                                    case
                                                                                        _self@14_0
                                                                                        of
                                                                                        [_head@16_0
                                                                                         | _tail@15_0 =
                                                                                               _] ->
                                                                                            _0@18_0 =
                                                                                                begin
                                                                                                    _element@17_0 =
                                                                                                        _tail@15_0,
                                                                                                    {_head@16_0,
                                                                                                     _element@17_0}
                                                                                                end,
                                                                                            case
                                                                                                _0@18_0
                                                                                                of
                                                                                                _value@19_0
                                                                                                    when
                                                                                                      (erlang:is_tuple(_value@19_0)
                                                                                                           andalso
                                                                                                           erlang:tuple_size(_value@19_0)
                                                                                                               =:=
                                                                                                               2)
                                                                                                          andalso
                                                                                                          erlang:element(1,
                                                                                                                         _value@19_0)
                                                                                                              =:=
                                                                                                              some ->
                                                                                                    {some,
                                                                                                     _value@19_0};
                                                                                                _value@19_0 ->
                                                                                                    _value@19_0
                                                                                            end;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                {some,
                                                                                 {_item@20_0,
                                                                                  _rest@21_0}} ->
                                                                                    _0@24_0 =
                                                                                        begin
                                                                                            _element@23_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@10_0,
                                                                                                                                    _rest@21_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@20_0,
                                                                                             _element@23_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@24_0
                                                                                            of
                                                                                            _value@25_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@25_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@25_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@25_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@25_0};
                                                                                            _value@25_0 ->
                                                                                                _value@25_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@26_0,
                                                                                          _next@27_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            [];
                                                                                        _value@28_0 =
                                                                                            {_item@26_0,
                                                                                             _next@27_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@28_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@28_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@28_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            []
                                                                                    end;
                                                                                _value@22_0 =
                                                                                    {_item@20_0,
                                                                                     _rest@21_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@22_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@22_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@22_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    _0@24_0 =
                                                                                        begin
                                                                                            _element@23_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@10_0,
                                                                                                                                    _rest@21_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@20_0,
                                                                                             _element@23_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@24_0
                                                                                            of
                                                                                            _value@25_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@25_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@25_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@25_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@25_0};
                                                                                            _value@25_0 ->
                                                                                                _value@25_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@26_0,
                                                                                          _next@27_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            [];
                                                                                        _value@28_0 =
                                                                                            {_item@26_0,
                                                                                             _next@27_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@28_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@28_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@28_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@29_0,
                                                                                          _next@30_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@30_0,
                                                                                                                  _item@29_0),
                                                                                            [];
                                                                                        _value@31_0 =
                                                                                            {_item@29_0,
                                                                                             _next@30_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@31_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@31_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@31_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@30_0,
                                                                                                                  _item@29_0),
                                                                                            []
                                                                                    end
                                                                            end;
                                                                        {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                         _item@32_0} ->
                                                                            _0@35_0 =
                                                                                begin
                                                                                    _element@34_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@10_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@32_0,
                                                                                     _element@34_0}
                                                                                end,
                                                                            case
                                                                                case
                                                                                    _0@35_0
                                                                                    of
                                                                                    _value@36_0
                                                                                        when
                                                                                          (erlang:is_tuple(_value@36_0)
                                                                                               andalso
                                                                                               erlang:tuple_size(_value@36_0)
                                                                                                   =:=
                                                                                                   2)
                                                                                              andalso
                                                                                              erlang:element(1,
                                                                                                             _value@36_0)
                                                                                                  =:=
                                                                                                  some ->
                                                                                        {some,
                                                                                         _value@36_0};
                                                                                    _value@36_0 ->
                                                                                        _value@36_0
                                                                                end
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                {some,
                                                                                 {_item@37_0,
                                                                                  _next@38_0}} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    [];
                                                                                _value@39_0 =
                                                                                    {_item@37_0,
                                                                                     _next@38_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@39_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@39_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@39_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    []
                                                                            end;
                                                                        _value@33_0 =
                                                                            _item@32_0
                                                                            when
                                                                              not
                                                                                  (_value@33_0
                                                                                       =:=
                                                                                       'Elixir.Patina.Core.Iter.IntersperseNext.First'),
                                                                              not
                                                                                  (_value@33_0
                                                                                       =:=
                                                                                       'Elixir.Patina.Core.Iter.IntersperseNext.Separator') ->
                                                                            _0@35_0 =
                                                                                begin
                                                                                    _element@34_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@10_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@32_0,
                                                                                     _element@34_0}
                                                                                end,
                                                                            case
                                                                                case
                                                                                    _0@35_0
                                                                                    of
                                                                                    _value@36_0
                                                                                        when
                                                                                          (erlang:is_tuple(_value@36_0)
                                                                                               andalso
                                                                                               erlang:tuple_size(_value@36_0)
                                                                                                   =:=
                                                                                                   2)
                                                                                              andalso
                                                                                              erlang:element(1,
                                                                                                             _value@36_0)
                                                                                                  =:=
                                                                                                  some ->
                                                                                        {some,
                                                                                         _value@36_0};
                                                                                    _value@36_0 ->
                                                                                        _value@36_0
                                                                                end
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                {some,
                                                                                 {_item@37_0,
                                                                                  _next@38_0}} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    [];
                                                                                _value@39_0 =
                                                                                    {_item@37_0,
                                                                                     _next@38_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@39_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@39_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@39_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    []
                                                                            end;
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                            case
                                                                                begin
                                                                                    _self@40_0 =
                                                                                        _iter@11_0,
                                                                                    case
                                                                                        _self@40_0
                                                                                        of
                                                                                        [_head@42_0
                                                                                         | _tail@41_0 =
                                                                                               _] ->
                                                                                            _0@44_0 =
                                                                                                begin
                                                                                                    _element@43_0 =
                                                                                                        _tail@41_0,
                                                                                                    {_head@42_0,
                                                                                                     _element@43_0}
                                                                                                end,
                                                                                            case
                                                                                                _0@44_0
                                                                                                of
                                                                                                _value@45_0
                                                                                                    when
                                                                                                      (erlang:is_tuple(_value@45_0)
                                                                                                           andalso
                                                                                                           erlang:tuple_size(_value@45_0)
                                                                                                               =:=
                                                                                                               2)
                                                                                                          andalso
                                                                                                          erlang:element(1,
                                                                                                                         _value@45_0)
                                                                                                              =:=
                                                                                                              some ->
                                                                                                    {some,
                                                                                                     _value@45_0};
                                                                                                _value@45_0 ->
                                                                                                    _value@45_0
                                                                                            end;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                {some,
                                                                                 {_item@46_0,
                                                                                  _rest@47_0}} ->
                                                                                    _0@52_0 =
                                                                                        begin
                                                                                            _element@51_0 =
                                                                                                begin
                                                                                                    _next@50_0 =
                                                                                                        case
                                                                                                            _item@46_0
                                                                                                            of
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0 ->
                                                                                                                _value@49_0
                                                                                                        end,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@10_0,
                                                                                                                                        _rest@47_0),
                                                                                                                      _next@50_0)
                                                                                                end,
                                                                                            {_separator@12_0,
                                                                                             _element@51_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@52_0
                                                                                            of
                                                                                            _value@53_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@53_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@53_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@53_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@53_0};
                                                                                            _value@53_0 ->
                                                                                                _value@53_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@54_0,
                                                                                          _next@55_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            [];
                                                                                        _value@56_0 =
                                                                                            {_item@54_0,
                                                                                             _next@55_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@56_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@56_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@56_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            []
                                                                                    end;
                                                                                _value@48_0 =
                                                                                    {_item@46_0,
                                                                                     _rest@47_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@48_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@48_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@48_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    _0@52_0 =
                                                                                        begin
                                                                                            _element@51_0 =
                                                                                                begin
                                                                                                    _next@50_0 =
                                                                                                        case
                                                                                                            _item@46_0
                                                                                                            of
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0 ->
                                                                                                                _value@49_0
                                                                                                        end,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@10_0,
                                                                                                                                        _rest@47_0),
                                                                                                                      _next@50_0)
                                                                                                end,
                                                                                            {_separator@12_0,
                                                                                             _element@51_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@52_0
                                                                                            of
                                                                                            _value@53_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@53_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@53_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@53_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@53_0};
                                                                                            _value@53_0 ->
                                                                                                _value@53_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@54_0,
                                                                                          _next@55_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            [];
                                                                                        _value@56_0 =
                                                                                            {_item@54_0,
                                                                                             _next@55_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@56_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@56_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@56_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@57_0,
                                                                                          _next@58_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@58_0,
                                                                                                                  _item@57_0),
                                                                                            [];
                                                                                        _value@59_0 =
                                                                                            {_item@57_0,
                                                                                             _next@58_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@59_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@59_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@59_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@58_0,
                                                                                                                  _item@57_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@9_1 =
                                                                _iter@9_0,
                                                            _acc@7_1 = _acc@7_0,
                                                            _branch_value@62_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@9_1, _acc@7_1)
                                    end
                            end(_iter@9_0, _acc@7_0),
    _self@63_0 = _acc@7_1,
    lists:reverse(_self@63_0).

intersperse_options(_xs@0_0) ->
    _self@5_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _separator@4_0 = case nil of
                                         _value@3_0 when _value@3_0 =:= nil ->
                                             {some, _value@3_0};
                                         _value@3_0 -> _value@3_0
                                     end,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@2_0,
                     _separator@4_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _iter@6_0 = _self@5_0,
    _acc@7_0 = [],
    _iter@9_0 = begin _self@8_0 = _iter@6_0, _self@8_0 end,
    {_iter@9_1, _acc@7_1} = fun _$patina_loop(_iter@9_0,
                                              _acc@7_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@9_2,
                                         _acc@7_2} ->
                                            {_iter@9_2, _acc@7_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@9_1,
                                                 _acc@7_1} ->
                                                    '$patina_marker':jump('$patina_label_0',
                                                                          _iter@9_1,
                                                                          _acc@7_1),
                                                    [];
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _next@60_0,
                                                         _item@61_0} ->
                                                            _iter@9_1 =
                                                                _next@60_0,
                                                            _acc@7_1 =
                                                                [_item@61_0
                                                                 | _acc@7_0],
                                                            {};
                                                        _ ->
                                                            _branch_value@62_0 =
                                                                begin
                                                                    _self@10_0 =
                                                                        _iter@9_0,
                                                                    {'Elixir.Patina.Core.Iter.Intersperse',
                                                                     _iter@11_0,
                                                                     _separator@12_0,
                                                                     _next@13_0} =
                                                                        _self@10_0,
                                                                    case
                                                                        _next@13_0
                                                                        of
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                            case
                                                                                begin
                                                                                    _self@14_0 =
                                                                                        _iter@11_0,
                                                                                    case
                                                                                        _self@14_0
                                                                                        of
                                                                                        [_head@16_0
                                                                                         | _tail@15_0 =
                                                                                               _] ->
                                                                                            _0@18_0 =
                                                                                                begin
                                                                                                    _element@17_0 =
                                                                                                        _tail@15_0,
                                                                                                    {_head@16_0,
                                                                                                     _element@17_0}
                                                                                                end,
                                                                                            case
                                                                                                _0@18_0
                                                                                                of
                                                                                                _value@19_0
                                                                                                    when
                                                                                                      (erlang:is_tuple(_value@19_0)
                                                                                                           andalso
                                                                                                           erlang:tuple_size(_value@19_0)
                                                                                                               =:=
                                                                                                               2)
                                                                                                          andalso
                                                                                                          erlang:element(1,
                                                                                                                         _value@19_0)
                                                                                                              =:=
                                                                                                              some ->
                                                                                                    {some,
                                                                                                     _value@19_0};
                                                                                                _value@19_0 ->
                                                                                                    _value@19_0
                                                                                            end;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                {some,
                                                                                 {_item@20_0,
                                                                                  _rest@21_0}} ->
                                                                                    _0@24_0 =
                                                                                        begin
                                                                                            _element@23_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@10_0,
                                                                                                                                    _rest@21_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@20_0,
                                                                                             _element@23_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@24_0
                                                                                            of
                                                                                            _value@25_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@25_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@25_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@25_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@25_0};
                                                                                            _value@25_0 ->
                                                                                                _value@25_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@26_0,
                                                                                          _next@27_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            [];
                                                                                        _value@28_0 =
                                                                                            {_item@26_0,
                                                                                             _next@27_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@28_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@28_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@28_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            []
                                                                                    end;
                                                                                _value@22_0 =
                                                                                    {_item@20_0,
                                                                                     _rest@21_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@22_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@22_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@22_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    _0@24_0 =
                                                                                        begin
                                                                                            _element@23_0 =
                                                                                                erlang:setelement(4,
                                                                                                                  erlang:setelement(2,
                                                                                                                                    _self@10_0,
                                                                                                                                    _rest@21_0),
                                                                                                                  'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                            {_item@20_0,
                                                                                             _element@23_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@24_0
                                                                                            of
                                                                                            _value@25_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@25_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@25_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@25_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@25_0};
                                                                                            _value@25_0 ->
                                                                                                _value@25_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@26_0,
                                                                                          _next@27_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            [];
                                                                                        _value@28_0 =
                                                                                            {_item@26_0,
                                                                                             _next@27_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@28_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@28_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@28_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@27_0,
                                                                                                                  _item@26_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@29_0,
                                                                                          _next@30_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@30_0,
                                                                                                                  _item@29_0),
                                                                                            [];
                                                                                        _value@31_0 =
                                                                                            {_item@29_0,
                                                                                             _next@30_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@31_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@31_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@31_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@30_0,
                                                                                                                  _item@29_0),
                                                                                            []
                                                                                    end
                                                                            end;
                                                                        {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                         _item@32_0} ->
                                                                            _0@35_0 =
                                                                                begin
                                                                                    _element@34_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@10_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@32_0,
                                                                                     _element@34_0}
                                                                                end,
                                                                            case
                                                                                case
                                                                                    _0@35_0
                                                                                    of
                                                                                    _value@36_0
                                                                                        when
                                                                                          (erlang:is_tuple(_value@36_0)
                                                                                               andalso
                                                                                               erlang:tuple_size(_value@36_0)
                                                                                                   =:=
                                                                                                   2)
                                                                                              andalso
                                                                                              erlang:element(1,
                                                                                                             _value@36_0)
                                                                                                  =:=
                                                                                                  some ->
                                                                                        {some,
                                                                                         _value@36_0};
                                                                                    _value@36_0 ->
                                                                                        _value@36_0
                                                                                end
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                {some,
                                                                                 {_item@37_0,
                                                                                  _next@38_0}} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    [];
                                                                                _value@39_0 =
                                                                                    {_item@37_0,
                                                                                     _next@38_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@39_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@39_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@39_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    []
                                                                            end;
                                                                        _value@33_0 =
                                                                            _item@32_0
                                                                            when
                                                                              not
                                                                                  (_value@33_0
                                                                                       =:=
                                                                                       'Elixir.Patina.Core.Iter.IntersperseNext.First'),
                                                                              not
                                                                                  (_value@33_0
                                                                                       =:=
                                                                                       'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                              not
                                                                                  ((erlang:is_tuple(_value@33_0)
                                                                                        andalso
                                                                                        erlang:tuple_size(_value@33_0)
                                                                                            =:=
                                                                                            2)
                                                                                       andalso
                                                                                       erlang:element(1,
                                                                                                      _value@33_0)
                                                                                           =:=
                                                                                           'Elixir.Patina.Core.Iter.IntersperseNext.Prepared') ->
                                                                            _0@35_0 =
                                                                                begin
                                                                                    _element@34_0 =
                                                                                        erlang:setelement(4,
                                                                                                          _self@10_0,
                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                    {_item@32_0,
                                                                                     _element@34_0}
                                                                                end,
                                                                            case
                                                                                case
                                                                                    _0@35_0
                                                                                    of
                                                                                    _value@36_0
                                                                                        when
                                                                                          (erlang:is_tuple(_value@36_0)
                                                                                               andalso
                                                                                               erlang:tuple_size(_value@36_0)
                                                                                                   =:=
                                                                                                   2)
                                                                                              andalso
                                                                                              erlang:element(1,
                                                                                                             _value@36_0)
                                                                                                  =:=
                                                                                                  some ->
                                                                                        {some,
                                                                                         _value@36_0};
                                                                                    _value@36_0 ->
                                                                                        _value@36_0
                                                                                end
                                                                                of
                                                                                nil ->
                                                                                    '$patina_marker':jump('$patina_label_1',
                                                                                                          _iter@9_0,
                                                                                                          _acc@7_0),
                                                                                    [];
                                                                                {some,
                                                                                 {_item@37_0,
                                                                                  _next@38_0}} ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    [];
                                                                                _value@39_0 =
                                                                                    {_item@37_0,
                                                                                     _next@38_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@39_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@39_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@39_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    '$patina_marker':jump('$patina_label_2',
                                                                                                          _next@38_0,
                                                                                                          _item@37_0),
                                                                                    []
                                                                            end;
                                                                        'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                            case
                                                                                begin
                                                                                    _self@40_0 =
                                                                                        _iter@11_0,
                                                                                    case
                                                                                        _self@40_0
                                                                                        of
                                                                                        [_head@42_0
                                                                                         | _tail@41_0 =
                                                                                               _] ->
                                                                                            _0@44_0 =
                                                                                                begin
                                                                                                    _element@43_0 =
                                                                                                        _tail@41_0,
                                                                                                    {_head@42_0,
                                                                                                     _element@43_0}
                                                                                                end,
                                                                                            case
                                                                                                _0@44_0
                                                                                                of
                                                                                                _value@45_0
                                                                                                    when
                                                                                                      (erlang:is_tuple(_value@45_0)
                                                                                                           andalso
                                                                                                           erlang:tuple_size(_value@45_0)
                                                                                                               =:=
                                                                                                               2)
                                                                                                          andalso
                                                                                                          erlang:element(1,
                                                                                                                         _value@45_0)
                                                                                                              =:=
                                                                                                              some ->
                                                                                                    {some,
                                                                                                     _value@45_0};
                                                                                                _value@45_0 ->
                                                                                                    _value@45_0
                                                                                            end;
                                                                                        [] ->
                                                                                            nil
                                                                                    end
                                                                                end
                                                                                of
                                                                                {some,
                                                                                 {_item@46_0,
                                                                                  _rest@47_0}} ->
                                                                                    _0@52_0 =
                                                                                        begin
                                                                                            _element@51_0 =
                                                                                                begin
                                                                                                    _next@50_0 =
                                                                                                        case
                                                                                                            _item@46_0
                                                                                                            of
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  (erlang:is_tuple(_value@49_0)
                                                                                                                       andalso
                                                                                                                       erlang:tuple_size(_value@49_0)
                                                                                                                           =:=
                                                                                                                           2)
                                                                                                                      andalso
                                                                                                                      erlang:element(1,
                                                                                                                                     _value@49_0)
                                                                                                                          =:=
                                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Prepared' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0 ->
                                                                                                                _value@49_0
                                                                                                        end,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@10_0,
                                                                                                                                        _rest@47_0),
                                                                                                                      _next@50_0)
                                                                                                end,
                                                                                            {_separator@12_0,
                                                                                             _element@51_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@52_0
                                                                                            of
                                                                                            _value@53_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@53_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@53_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@53_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@53_0};
                                                                                            _value@53_0 ->
                                                                                                _value@53_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@54_0,
                                                                                          _next@55_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            [];
                                                                                        _value@56_0 =
                                                                                            {_item@54_0,
                                                                                             _next@55_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@56_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@56_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@56_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            []
                                                                                    end;
                                                                                _value@48_0 =
                                                                                    {_item@46_0,
                                                                                     _rest@47_0}
                                                                                    when
                                                                                      not
                                                                                          ((erlang:is_tuple(_value@48_0)
                                                                                                andalso
                                                                                                erlang:tuple_size(_value@48_0)
                                                                                                    =:=
                                                                                                    2)
                                                                                               andalso
                                                                                               erlang:element(1,
                                                                                                              _value@48_0)
                                                                                                   =:=
                                                                                                   some) ->
                                                                                    _0@52_0 =
                                                                                        begin
                                                                                            _element@51_0 =
                                                                                                begin
                                                                                                    _next@50_0 =
                                                                                                        case
                                                                                                            _item@46_0
                                                                                                            of
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  _value@49_0
                                                                                                                      =:=
                                                                                                                      'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0
                                                                                                                when
                                                                                                                  (erlang:is_tuple(_value@49_0)
                                                                                                                       andalso
                                                                                                                       erlang:tuple_size(_value@49_0)
                                                                                                                           =:=
                                                                                                                           2)
                                                                                                                      andalso
                                                                                                                      erlang:element(1,
                                                                                                                                     _value@49_0)
                                                                                                                          =:=
                                                                                                                          'Elixir.Patina.Core.Iter.IntersperseNext.Prepared' ->
                                                                                                                {'Elixir.Patina.Core.Iter.IntersperseNext.Prepared',
                                                                                                                 _value@49_0};
                                                                                                            _value@49_0 ->
                                                                                                                _value@49_0
                                                                                                        end,
                                                                                                    erlang:setelement(4,
                                                                                                                      erlang:setelement(2,
                                                                                                                                        _self@10_0,
                                                                                                                                        _rest@47_0),
                                                                                                                      _next@50_0)
                                                                                                end,
                                                                                            {_separator@12_0,
                                                                                             _element@51_0}
                                                                                        end,
                                                                                    case
                                                                                        case
                                                                                            _0@52_0
                                                                                            of
                                                                                            _value@53_0
                                                                                                when
                                                                                                  (erlang:is_tuple(_value@53_0)
                                                                                                       andalso
                                                                                                       erlang:tuple_size(_value@53_0)
                                                                                                           =:=
                                                                                                           2)
                                                                                                      andalso
                                                                                                      erlang:element(1,
                                                                                                                     _value@53_0)
                                                                                                          =:=
                                                                                                          some ->
                                                                                                {some,
                                                                                                 _value@53_0};
                                                                                            _value@53_0 ->
                                                                                                _value@53_0
                                                                                        end
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@54_0,
                                                                                          _next@55_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            [];
                                                                                        _value@56_0 =
                                                                                            {_item@54_0,
                                                                                             _next@55_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@56_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@56_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@56_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@55_0,
                                                                                                                  _item@54_0),
                                                                                            []
                                                                                    end;
                                                                                nil ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_1',
                                                                                                                  _iter@9_0,
                                                                                                                  _acc@7_0),
                                                                                            [];
                                                                                        {some,
                                                                                         {_item@57_0,
                                                                                          _next@58_0}} ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@58_0,
                                                                                                                  _item@57_0),
                                                                                            [];
                                                                                        _value@59_0 =
                                                                                            {_item@57_0,
                                                                                             _next@58_0}
                                                                                            when
                                                                                              not
                                                                                                  ((erlang:is_tuple(_value@59_0)
                                                                                                        andalso
                                                                                                        erlang:tuple_size(_value@59_0)
                                                                                                            =:=
                                                                                                            2)
                                                                                                       andalso
                                                                                                       erlang:element(1,
                                                                                                                      _value@59_0)
                                                                                                           =:=
                                                                                                           some) ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _next@58_0,
                                                                                                                  _item@57_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                    end
                                                                end,
                                                            _iter@9_1 =
                                                                _iter@9_0,
                                                            _acc@7_1 = _acc@7_0,
                                                            _branch_value@62_0
                                                    end
                                            end,
                                            _$patina_loop(_iter@9_1, _acc@7_1)
                                    end
                            end(_iter@9_0, _acc@7_0),
    _self@63_0 = _acc@7_1,
    lists:reverse(_self@63_0).

collect_without_inlining(_witnesses_where_collect_without_inlining@0_0,
                         _iter@1_0) ->
    _witness_Iterator@2_0 = erlang:element(1,
                                           _witnesses_where_collect_without_inlining@0_0),
    _vtable_Iterator@3_0 = erlang:element(1,
                                          _witness_Iterator@2_0),
    _fn_Iterator_collect@4_0 = erlang:element(6,
                                              _vtable_Iterator@3_0),
    _witness_FromIterator@5_0 =
        'Elixir.Patina.Core.List':'core::iter::FromIterator<_>::$patina_witness'(),
    _witnesses_where_Iterator_collect@6_0 =
        {_witness_FromIterator@5_0},
    _fn_Iterator_collect@4_0(_witness_Iterator@2_0,
                             _witnesses_where_Iterator_collect@6_0,
                             _iter@1_0).

intersperse_without_inlining(_xs@0_0) ->
    _witness_Iterator@1_0 =
        'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::$patina_witness'(),
    _witnesses_where_Iterator@2_0 = {_witness_Iterator@1_0},
    _witness_Iterator@3_0 =
        'Elixir.Patina.Core.Iter.Intersperse':'core::iter::Iterator::$patina_witness'(_witnesses_where_Iterator@2_0),
    _witnesses_where_collect_without_inlining@4_0 =
        {_witness_Iterator@3_0},
    collect_without_inlining(_witnesses_where_collect_without_inlining@4_0,
                             begin
                                 _self@6_0 = begin
                                                 _self@5_0 = _xs@0_0, _self@5_0
                                             end,
                                 _separator@7_0 = 0,
                                 {'Elixir.Patina.Core.Iter.Intersperse',
                                  _self@6_0,
                                  _separator@7_0,
                                  'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                             end).

take_interspersed_and_log_mapped(_xs@0_0, _n@1_0) ->
    _iter@8_0 = begin
                    _self@6_0 = begin
                                    _self@3_0 = begin
                                                    _self@2_0 = _xs@0_0,
                                                    _self@2_0
                                                end,
                                    _f@5_0 = fun (_x@4_0) ->
                                                     erlang:put(_x@4_0, true),
                                                     _x@4_0
                                             end,
                                    {'Elixir.Patina.Core.Iter.Map',
                                     _self@3_0,
                                     _f@5_0}
                                end,
                    _separator@7_0 = 0,
                    {'Elixir.Patina.Core.Iter.Intersperse',
                     _self@6_0,
                     _separator@7_0,
                     'Elixir.Patina.Core.Iter.IntersperseNext.First'}
                end,
    _taken@9_0 = [],
    _left@10_0 = _n@1_0,
    {_left@10_1, _iter@8_1, _taken@9_1} = fun
                                              _$patina_loop(_left@10_0,
                                                            _iter@8_0,
                                                            _taken@9_0) ->
                                                  case [] of
                                                      {'$patina_label_0',
                                                       _left@10_2,
                                                       _iter@8_2,
                                                       _taken@9_2} ->
                                                          {_left@10_2,
                                                           _iter@8_2,
                                                           _taken@9_2};
                                                      _ ->
                                                          case _left@10_0 > 0 of
                                                              true ->
                                                                  case begin
                                                                           _self@11_0 =
                                                                               _iter@8_0,
                                                                           {'Elixir.Patina.Core.Iter.Intersperse',
                                                                            _iter@12_0,
                                                                            _separator@13_0,
                                                                            _next@14_0} =
                                                                               _self@11_0,
                                                                           case
                                                                               _next@14_0
                                                                               of
                                                                               'Elixir.Patina.Core.Iter.IntersperseNext.First' ->
                                                                                   case
                                                                                       begin
                                                                                           _self@15_0 =
                                                                                               _iter@12_0,
                                                                                           {'Elixir.Patina.Core.Iter.Map',
                                                                                            _iter@16_0,
                                                                                            _mapper@17_0} =
                                                                                               _self@15_0,
                                                                                           case
                                                                                               begin
                                                                                                   _self@18_0 =
                                                                                                       _iter@16_0,
                                                                                                   case
                                                                                                       _self@18_0
                                                                                                       of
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
                                                                                                       [] ->
                                                                                                           nil
                                                                                                   end
                                                                                               end
                                                                                               of
                                                                                               _value@25_0 =
                                                                                                   {_item@23_0,
                                                                                                    _rest@24_0} ->
                                                                                                   _0@28_0 =
                                                                                                       begin
                                                                                                           _element@26_0 =
                                                                                                               _mapper@17_0(_item@23_0),
                                                                                                           _element@27_0 =
                                                                                                               erlang:setelement(2,
                                                                                                                                 _self@15_0,
                                                                                                                                 _rest@24_0),
                                                                                                           {_element@26_0,
                                                                                                            _element@27_0}
                                                                                                       end,
                                                                                                   _0@28_0;
                                                                                               nil ->
                                                                                                   nil
                                                                                           end
                                                                                       end
                                                                                       of
                                                                                       _value@31_0 =
                                                                                           {_item@29_0,
                                                                                            _rest@30_0} ->
                                                                                           _0@33_0 =
                                                                                               begin
                                                                                                   _element@32_0 =
                                                                                                       erlang:setelement(4,
                                                                                                                         erlang:setelement(2,
                                                                                                                                           _self@11_0,
                                                                                                                                           _rest@30_0),
                                                                                                                         'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                                   {_item@29_0,
                                                                                                    _element@32_0}
                                                                                               end,
                                                                                           _0@33_0;
                                                                                       nil ->
                                                                                           nil
                                                                                   end;
                                                                               _value@35_0 =
                                                                                   _item@34_0
                                                                                   when
                                                                                     erlang:is_integer(_value@35_0) ->
                                                                                   _0@37_0 =
                                                                                       begin
                                                                                           _element@36_0 =
                                                                                               erlang:setelement(4,
                                                                                                                 _self@11_0,
                                                                                                                 'Elixir.Patina.Core.Iter.IntersperseNext.Separator'),
                                                                                           {_item@34_0,
                                                                                            _element@36_0}
                                                                                       end,
                                                                                   _0@37_0;
                                                                               'Elixir.Patina.Core.Iter.IntersperseNext.Separator' ->
                                                                                   case
                                                                                       begin
                                                                                           _self@38_0 =
                                                                                               _iter@12_0,
                                                                                           {'Elixir.Patina.Core.Iter.Map',
                                                                                            _iter@39_0,
                                                                                            _mapper@40_0} =
                                                                                               _self@38_0,
                                                                                           case
                                                                                               begin
                                                                                                   _self@41_0 =
                                                                                                       _iter@39_0,
                                                                                                   case
                                                                                                       _self@41_0
                                                                                                       of
                                                                                                       [_head@43_0
                                                                                                        | _tail@42_0 =
                                                                                                              _] ->
                                                                                                           _0@45_0 =
                                                                                                               begin
                                                                                                                   _element@44_0 =
                                                                                                                       _tail@42_0,
                                                                                                                   {_head@43_0,
                                                                                                                    _element@44_0}
                                                                                                               end,
                                                                                                           _0@45_0;
                                                                                                       [] ->
                                                                                                           nil
                                                                                                   end
                                                                                               end
                                                                                               of
                                                                                               _value@48_0 =
                                                                                                   {_item@46_0,
                                                                                                    _rest@47_0} ->
                                                                                                   _0@51_0 =
                                                                                                       begin
                                                                                                           _element@49_0 =
                                                                                                               _mapper@40_0(_item@46_0),
                                                                                                           _element@50_0 =
                                                                                                               erlang:setelement(2,
                                                                                                                                 _self@38_0,
                                                                                                                                 _rest@47_0),
                                                                                                           {_element@49_0,
                                                                                                            _element@50_0}
                                                                                                       end,
                                                                                                   _0@51_0;
                                                                                               nil ->
                                                                                                   nil
                                                                                           end
                                                                                       end
                                                                                       of
                                                                                       _value@54_0 =
                                                                                           {_item@52_0,
                                                                                            _rest@53_0} ->
                                                                                           _0@57_0 =
                                                                                               begin
                                                                                                   _element@56_0 =
                                                                                                       begin
                                                                                                           _next@55_0 =
                                                                                                               _item@52_0,
                                                                                                           erlang:setelement(4,
                                                                                                                             erlang:setelement(2,
                                                                                                                                               _self@11_0,
                                                                                                                                               _rest@53_0),
                                                                                                                             _next@55_0)
                                                                                                       end,
                                                                                                   {_separator@13_0,
                                                                                                    _element@56_0}
                                                                                               end,
                                                                                           _0@57_0;
                                                                                       nil ->
                                                                                           nil
                                                                                   end
                                                                           end
                                                                       end
                                                                      of
                                                                      _value@60_0 =
                                                                          {_item@58_0,
                                                                           _rest@59_0} ->
                                                                          _taken@9_1 =
                                                                              [_item@58_0
                                                                               | _taken@9_0],
                                                                          _iter@8_1 =
                                                                              _rest@59_0,
                                                                          _left@10_1 =
                                                                              _left@10_0
                                                                                  -
                                                                                  1,
                                                                          {};
                                                                      nil ->
                                                                          _branch_value@61_0 =
                                                                              begin
                                                                                  _left@10_1 =
                                                                                      0,
                                                                                  {}
                                                                              end,
                                                                          _taken@9_1 =
                                                                              _taken@9_0,
                                                                          _iter@8_1 =
                                                                              _iter@8_0,
                                                                          _branch_value@61_0
                                                                  end;
                                                              _ ->
                                                                  _branch_value@62_0 =
                                                                      begin
                                                                          '$patina_marker':jump('$patina_label_0',
                                                                                                _left@10_0,
                                                                                                _iter@8_0,
                                                                                                _taken@9_0),
                                                                          []
                                                                      end,
                                                                  _taken@9_1 =
                                                                      _taken@9_0,
                                                                  _iter@8_1 =
                                                                      _iter@8_0,
                                                                  _left@10_1 =
                                                                      _left@10_0,
                                                                  _branch_value@62_0
                                                          end,
                                                          _$patina_loop(_left@10_1,
                                                                        _iter@8_1,
                                                                        _taken@9_1)
                                                  end
                                          end(_left@10_0,
                                              _iter@8_0,
                                              _taken@9_0),
    _self@63_0 = _taken@9_1,
    lists:reverse(_self@63_0).
