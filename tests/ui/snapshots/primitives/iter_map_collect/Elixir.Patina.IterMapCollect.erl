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
         split_empty/1]).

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
                    'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@2_0,
                                                                             _f@4_0)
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
                                                                    #'Elixir.Patina.Core.Iter.Map':'Map'{'0'
                                                                                                             =
                                                                                                             _iter@11_0,
                                                                                                         '1'
                                                                                                             =
                                                                                                             _f@12_0} =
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
                                                                                        _f@12_0(_item@18_0),
                                                                                    _element@22_0 =
                                                                                        'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_rest@19_0,
                                                                                                                                                 _f@12_0),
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
    _witness_Iterator@1_0 =
        'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::$patina_witness'(),
    _witnesses_where_Iterator@2_0 = {_witness_Iterator@1_0},
    _witness_Iterator@3_0 =
        'Elixir.Patina.Core.Iter.Map':'core::iter::Iterator::$patina_witness'(_witnesses_where_Iterator@2_0),
    _self@11_0 = begin
                     _self@8_0 = begin
                                     _self@5_0 = begin
                                                     _self@4_0 = _xs@0_0,
                                                     _self@4_0
                                                 end,
                                     _f@7_0 = fun (_x@6_0) -> _x@6_0 + 1 end,
                                     'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@5_0,
                                                                                              _f@7_0)
                                 end,
                     _f@10_0 = fun (_x@9_0) -> _x@9_0 * 10 end,
                     'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@8_0,
                                                                              _f@10_0)
                 end,
    _iter@12_0 = _self@11_0,
    _acc@13_0 = [],
    _iter@15_0 = begin
                     _self@14_0 = _iter@12_0, _self@14_0
                 end,
    {_iter@15_1, _acc@13_1} = fun _$patina_loop(_iter@15_0,
                                                _acc@13_0) ->
                                      case [] of
                                          {'$patina_label_0',
                                           _iter@15_2,
                                           _acc@13_2} ->
                                              {_iter@15_2, _acc@13_2};
                                          _ ->
                                              case [] of
                                                  {'$patina_label_1',
                                                   _iter@15_1,
                                                   _acc@13_1} ->
                                                      '$patina_marker':jump('$patina_label_0',
                                                                            _iter@15_1,
                                                                            _acc@13_1),
                                                      [];
                                                  _ ->
                                                      case [] of
                                                          {'$patina_label_2',
                                                           _next@31_0,
                                                           _item@32_0} ->
                                                              _iter@15_1 =
                                                                  _next@31_0,
                                                              _acc@13_1 =
                                                                  [_item@32_0
                                                                   | _acc@13_0],
                                                              {};
                                                          _ ->
                                                              _branch_value@33_0 =
                                                                  begin
                                                                      _self@16_0 =
                                                                          _iter@15_0,
                                                                      #'Elixir.Patina.Core.Iter.Map':'Map'{'0'
                                                                                                               =
                                                                                                               _iter@17_0,
                                                                                                           '1'
                                                                                                               =
                                                                                                               _f@18_0} =
                                                                          _self@16_0,
                                                                      case
                                                                          'Elixir.Patina.Core.Iter.Map':'core::iter::Iterator::next'(_witness_Iterator@3_0,
                                                                                                                                     _iter@17_0)
                                                                          of
                                                                          _value@21_0 =
                                                                              {_item@19_0,
                                                                               _rest@20_0} ->
                                                                              _0@24_0 =
                                                                                  begin
                                                                                      _element@22_0 =
                                                                                          _f@18_0(_item@19_0),
                                                                                      _element@23_0 =
                                                                                          'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_rest@20_0,
                                                                                                                                                   _f@18_0),
                                                                                      {_element@22_0,
                                                                                       _element@23_0}
                                                                                  end,
                                                                              case
                                                                                  _0@24_0
                                                                                  of
                                                                                  nil ->
                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                            _iter@15_0,
                                                                                                            _acc@13_0),
                                                                                      [];
                                                                                  _value@27_0 =
                                                                                      {_item@25_0,
                                                                                       _next@26_0} ->
                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                            _next@26_0,
                                                                                                            _item@25_0),
                                                                                      []
                                                                              end;
                                                                          nil ->
                                                                              case
                                                                                  nil
                                                                                  of
                                                                                  nil ->
                                                                                      '$patina_marker':jump('$patina_label_1',
                                                                                                            _iter@15_0,
                                                                                                            _acc@13_0),
                                                                                      [];
                                                                                  _value@30_0 =
                                                                                      {_item@28_0,
                                                                                       _next@29_0} ->
                                                                                      '$patina_marker':jump('$patina_label_2',
                                                                                                            _next@29_0,
                                                                                                            _item@28_0),
                                                                                      []
                                                                              end
                                                                      end
                                                                  end,
                                                              _iter@15_1 =
                                                                  _iter@15_0,
                                                              _acc@13_1 =
                                                                  _acc@13_0,
                                                              _branch_value@33_0
                                                      end
                                              end,
                                              _$patina_loop(_iter@15_1,
                                                            _acc@13_1)
                                      end
                              end(_iter@15_0, _acc@13_0),
    _self@34_0 = _acc@13_1,
    lists:reverse(_self@34_0).

range_squares(_n@0_0) ->
    _self@4_0 = begin
                    _self@1_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _n@0_0},
                    _f@3_0 = fun (_x@2_0) -> _x@2_0 * _x@2_0 end,
                    'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@1_0,
                                                                             _f@3_0)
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
                                                                    #'Elixir.Patina.Core.Iter.Map':'Map'{'0'
                                                                                                             =
                                                                                                             _iter@10_0,
                                                                                                         '1'
                                                                                                             =
                                                                                                             _f@11_0} =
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
                                                                                        _f@11_0(_item@18_0),
                                                                                    _element@22_0 =
                                                                                        'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_rest@19_0,
                                                                                                                                                 _f@11_0),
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
    _witness_Iterator@1_0 =
        'Elixir.Patina.Core.Str.Chars':'core::iter::Iterator::$patina_witness'(),
    _witnesses_where_Iterator@2_0 = {_witness_Iterator@1_0},
    _witness_Iterator@3_0 =
        'Elixir.Patina.Core.Iter.Map':'core::iter::Iterator::$patina_witness'(_witnesses_where_Iterator@2_0),
    _witness_FromIterator@4_0 =
        'Elixir.Patina.Core.List':'core::iter::FromIterator<_>::$patina_witness'(),
    _witnesses_where_Iterator_collect@5_0 =
        {_witness_FromIterator@4_0},
    _self@12_0 = begin
                     _self@7_0 = begin _self@6_0 = _s@0_0, _self@6_0 end,
                     _f@11_0 = fun (_c@8_0) ->
                                       case begin
                                                _self@9_0 = _c@8_0,
                                                _c@10_0 = _self@9_0,
                                                (((((((((_c@10_0 >= 9 andalso
                                                             _c@10_0 =< 13
                                                             orelse
                                                             _c@10_0 =:= 32)
                                                            orelse
                                                            _c@10_0 =:= 133)
                                                           orelse
                                                           _c@10_0 =:= 160)
                                                          orelse
                                                          _c@10_0 =:= 5760)
                                                         orelse
                                                         _c@10_0 >= 8192 andalso
                                                             _c@10_0 =< 8202)
                                                        orelse _c@10_0 =:= 8232)
                                                       orelse _c@10_0 =:= 8233)
                                                      orelse _c@10_0 =:= 8239)
                                                     orelse _c@10_0 =:= 8287)
                                                    orelse _c@10_0 =:= 12288
                                            end
                                           of
                                           true -> $-;
                                           _ -> _c@8_0
                                       end
                               end,
                     'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@7_0,
                                                                              _f@11_0)
                 end,
    _iter@13_0 = _self@12_0,
    _chars@15_0 =
        'Elixir.Patina.Core.Iter':'core::iter::Iterator::collect'(_witness_Iterator@3_0,
                                                                  _witnesses_where_Iterator_collect@5_0,
                                                                  begin
                                                                      _self@14_0 =
                                                                          _iter@13_0,
                                                                      _self@14_0
                                                                  end),
    unicode:characters_to_binary(_chars@15_0).

join(_parts@0_0) ->
    _witness_Iterator@1_0 =
        'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::$patina_witness'(),
    _witness_FromIterator@2_0 =
        'Elixir.Patina.Core.List':'core::iter::FromIterator<_>::$patina_witness'(),
    _witnesses_where_Iterator_collect@3_0 =
        {_witness_FromIterator@2_0},
    _self@5_0 = begin _self@4_0 = _parts@0_0, _self@4_0 end,
    _iter@6_0 = _self@5_0,
    _parts@8_0 =
        'Elixir.Patina.Core.Iter':'core::iter::Iterator::collect'(_witness_Iterator@1_0,
                                                                  _witnesses_where_Iterator_collect@3_0,
                                                                  begin
                                                                      _self@7_0 =
                                                                          _iter@6_0,
                                                                      _self@7_0
                                                                  end),
    erlang:iolist_to_binary(_parts@8_0).

to_map(_xs@0_0) ->
    _witness_Iterator@1_0 =
        'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::$patina_witness'(),
    _witnesses_where_Iterator@2_0 = {_witness_Iterator@1_0},
    _witness_Iterator@3_0 =
        'Elixir.Patina.Core.Iter.Map':'core::iter::Iterator::$patina_witness'(_witnesses_where_Iterator@2_0),
    _witness_FromIterator@4_0 =
        'Elixir.Patina.Core.List':'core::iter::FromIterator<_>::$patina_witness'(),
    _witnesses_where_Iterator_collect@5_0 =
        {_witness_FromIterator@4_0},
    _self@11_0 = begin
                     _self@7_0 = begin _self@6_0 = _xs@0_0, _self@6_0 end,
                     _f@10_0 = fun (_x@8_0) ->
                                       _element@9_0 = _x@8_0 * _x@8_0,
                                       {_x@8_0, _element@9_0}
                               end,
                     'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@7_0,
                                                                              _f@10_0)
                 end,
    _iter@12_0 = _self@11_0,
    _entries@14_0 =
        'Elixir.Patina.Core.Iter':'core::iter::Iterator::collect'(_witness_Iterator@3_0,
                                                                  _witnesses_where_Iterator_collect@5_0,
                                                                  begin
                                                                      _self@13_0 =
                                                                          _iter@12_0,
                                                                      _self@13_0
                                                                  end),
    maps:from_list(_entries@14_0).

mapped_count(_xs@0_0) ->
    _self@5_0 = begin
                    _self@2_0 = begin _self@1_0 = _xs@0_0, _self@1_0 end,
                    _f@4_0 = fun (_x@3_0) -> _x@3_0 + 1 end,
                    'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@2_0,
                                                                             _f@4_0)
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
                                                                    #'Elixir.Patina.Core.Iter.Map':'Map'{'0'
                                                                                                             =
                                                                                                             _iter@10_0,
                                                                                                         '1'
                                                                                                             =
                                                                                                             _f@11_0} =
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
                                                                                        _f@11_0(_item@17_0),
                                                                                    _element@21_0 =
                                                                                        'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_rest@18_0,
                                                                                                                                                 _f@11_0),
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

split_empty(_s@0_0) ->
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
                                                                                      'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_self@10_0,
                                                                                                                                               _f@12_0)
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
                                                                                                                          #'Elixir.Patina.Core.Iter.Map':'Map'{'0'
                                                                                                                                                                   =
                                                                                                                                                                   _iter@19_0,
                                                                                                                                                               '1'
                                                                                                                                                                   =
                                                                                                                                                                   _f@20_0} =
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
                                                                                                                                              _f@20_0(_item@26_0),
                                                                                                                                          _element@30_0 =
                                                                                                                                              'Elixir.Patina.Core.Iter.Map':'$patina_constructor__Map'(_rest@27_0,
                                                                                                                                                                                                       _f@20_0),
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
