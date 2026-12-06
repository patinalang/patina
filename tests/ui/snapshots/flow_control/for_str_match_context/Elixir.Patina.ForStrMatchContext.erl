-file("tests/ui/src/flow_control/for_str_match_conte"
      "xt.pt",
      5).

-module('Elixir.Patina.ForStrMatchContext').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         sum_chars/1,
         sum_chars_not_inlined/1]).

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

sum_chars(_s@0_0) ->
    _total@1_0 = 0,
    case [] of
        {'$patina_label_3', _iter@5_0} ->
            {_iter@5_1, _total@1_1} = fun _$patina_loop(_iter@5_0,
                                                        _total@1_0) ->
                                              case [] of
                                                  {'$patina_label_0',
                                                   _iter@5_2,
                                                   _total@1_2} ->
                                                      {_iter@5_2, _total@1_2};
                                                  _ ->
                                                      case [] of
                                                          {'$patina_label_1',
                                                           _iter@5_1,
                                                           _total@1_1} ->
                                                              '$patina_marker':jump('$patina_label_0',
                                                                                    _iter@5_1,
                                                                                    _total@1_1),
                                                              [];
                                                          _ ->
                                                              case [] of
                                                                  {'$patina_label_2',
                                                                   _next@17_0,
                                                                   _c@18_0} ->
                                                                      _iter@5_1 =
                                                                          _next@17_0,
                                                                      _total@1_1 =
                                                                          _total@1_0
                                                                              +
                                                                              _c@18_0,
                                                                      {};
                                                                  _ ->
                                                                      _branch_value@19_0 =
                                                                          begin
                                                                              _self@6_0 =
                                                                                  _iter@5_0,
                                                                              case
                                                                                  _self@6_0
                                                                                  of
                                                                                  <<_c@7_0/utf8,
                                                                                    _rest@8_0/binary>> ->
                                                                                      _0@10_0 =
                                                                                          begin
                                                                                              _element@9_0 =
                                                                                                  _rest@8_0,
                                                                                              {_c@7_0,
                                                                                               _element@9_0}
                                                                                          end,
                                                                                      case
                                                                                          _0@10_0
                                                                                          of
                                                                                          nil ->
                                                                                              '$patina_marker':jump('$patina_label_1',
                                                                                                                    _iter@5_0,
                                                                                                                    _total@1_0),
                                                                                              [];
                                                                                          _value@13_0 =
                                                                                              {_c@11_0,
                                                                                               _next@12_0} ->
                                                                                              '$patina_marker':jump('$patina_label_2',
                                                                                                                    _next@12_0,
                                                                                                                    _c@11_0),
                                                                                              []
                                                                                      end;
                                                                                  _ ->
                                                                                      case
                                                                                          nil
                                                                                          of
                                                                                          nil ->
                                                                                              '$patina_marker':jump('$patina_label_1',
                                                                                                                    _iter@5_0,
                                                                                                                    _total@1_0),
                                                                                              [];
                                                                                          _value@16_0 =
                                                                                              {_c@14_0,
                                                                                               _next@15_0} ->
                                                                                              '$patina_marker':jump('$patina_label_2',
                                                                                                                    _next@15_0,
                                                                                                                    _c@14_0),
                                                                                              []
                                                                                      end
                                                                              end
                                                                          end,
                                                                      _iter@5_1 =
                                                                          _iter@5_0,
                                                                      _total@1_1 =
                                                                          _total@1_0,
                                                                      _branch_value@19_0
                                                              end
                                                      end,
                                                      _$patina_loop(_iter@5_1,
                                                                    _total@1_1)
                                              end
                                      end(_iter@5_0, _total@1_0),
            {};
        _ ->
            _branch_value@20_0 = begin
                                     _self@2_0 = _s@0_0,
                                     _self@3_0 = _self@2_0,
                                     _iter@4_0 = _self@3_0,
                                     '$patina_marker':jump('$patina_label_3',
                                                           _iter@4_0),
                                     []
                                 end,
            _total@1_1 = _total@1_0,
            _branch_value@20_0
    end,
    _total@1_1.

sum_chars_not_inlined(_s@0_0) ->
    _witness_Iterator@1_0 =
        'Elixir.Patina.ForStrMatchContext.Chars':'core::Iterator::$patina_witness'(),
    _total@2_0 = 0,
    _iter@4_0 = begin _self@3_0 = _s@0_0, _self@3_0 end,
    {_iter@4_1, _total@2_1} = fun _$patina_loop(_iter@4_0,
                                                _total@2_0) ->
                                      case [] of
                                          {'$patina_label_0',
                                           _iter@4_2,
                                           _total@2_2} ->
                                              {_iter@4_2, _total@2_2};
                                          _ ->
                                              case
                                                  'Elixir.Patina.ForStrMatchContext.Chars':'core::Iterator::next'(_witness_Iterator@1_0,
                                                                                                                  _iter@4_0)
                                                  of
                                                  nil ->
                                                      _branch_value@8_0 = begin
                                                                              '$patina_marker':jump('$patina_label_0',
                                                                                                    _iter@4_0,
                                                                                                    _total@2_0),
                                                                              []
                                                                          end,
                                                      _iter@4_1 = _iter@4_0,
                                                      _total@2_1 = _total@2_0,
                                                      _branch_value@8_0;
                                                  _value@7_0 = {_c@5_0,
                                                                _next@6_0} ->
                                                      _iter@4_1 = _next@6_0,
                                                      _total@2_1 = _total@2_0 +
                                                                       _c@5_0,
                                                      {}
                                              end,
                                              _$patina_loop(_iter@4_1,
                                                            _total@2_1)
                                      end
                              end(_iter@4_0, _total@2_0),
    _total@2_1.
