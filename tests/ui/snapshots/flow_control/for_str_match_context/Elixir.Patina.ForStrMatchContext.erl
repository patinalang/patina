-file("tests/ui/src/flow_control/for_str_match_conte"
      "xt.pt",
      1).

-module('Elixir.Patina.ForStrMatchContext').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'/1,
         'core::iter::Iterator::$patina_witness<for_str_match_context::Chars>'/0,
         'core::iter::Iterator::next<for_str_match_context::Chars>'/2,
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

'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'(_witness_Iterator@0_0) ->
    {}.

'core::iter::Iterator::$patina_witness<for_str_match_context::Chars>'() ->
    {{fun 'Elixir.Patina.ForStrMatchContext':'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'/1,
      fun 'Elixir.Patina.ForStrMatchContext':'core::iter::Iterator::next<for_str_match_context::Chars>'/2,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::count'/2,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::map'/3,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::intersperse'/3,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::collect'/3},
     {},
     {}}.

'core::iter::Iterator::next<for_str_match_context::Chars>'(_witness_Iterator@0_0,
                                                           _self@1_0) ->
    case _self@1_0 of
        <<_c@2_0/utf8, _rest@3_0/binary>> ->
            _0@5_0 = begin
                         _element@4_0 = _rest@3_0, {_c@2_0, _element@4_0}
                     end,
            _0@5_0;
        _ -> nil
    end.

'sum_chars$patina_loop_0'(_iter@4_0, _total@1_0) ->
    case [] of
        {'$patina_label_0', _total@1_2} -> _total@1_2;
        _ ->
            case [] of
                {'$patina_label_1', _iter@4_1, _total@1_1} ->
                    '$patina_marker':jump('$patina_label_0', _total@1_1),
                    [];
                _ ->
                    case [] of
                        {'$patina_label_2', _next@16_0, _c@17_0} ->
                            _iter@4_1 = _next@16_0,
                            _total@1_1 = _total@1_0 + _c@17_0,
                            {};
                        _ ->
                            _branch_value@18_0 = begin
                                                     _self@5_0 = _iter@4_0,
                                                     case _self@5_0 of
                                                         <<_c@6_0/utf8,
                                                           _rest@7_0/binary>> ->
                                                             _0@9_0 = begin
                                                                          _element@8_0 =
                                                                              _rest@7_0,
                                                                          {_c@6_0,
                                                                           _element@8_0}
                                                                      end,
                                                             case _0@9_0 of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@4_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@12_0 =
                                                                     {_c@10_0,
                                                                      _next@11_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@11_0,
                                                                                           _c@10_0),
                                                                     []
                                                             end;
                                                         _ ->
                                                             case nil of
                                                                 nil ->
                                                                     '$patina_marker':jump('$patina_label_1',
                                                                                           _iter@4_0,
                                                                                           _total@1_0),
                                                                     [];
                                                                 _value@15_0 =
                                                                     {_c@13_0,
                                                                      _next@14_0} ->
                                                                     '$patina_marker':jump('$patina_label_2',
                                                                                           _next@14_0,
                                                                                           _c@13_0),
                                                                     []
                                                             end
                                                     end
                                                 end,
                            _iter@4_1 = _iter@4_0,
                            _total@1_1 = _total@1_0,
                            _branch_value@18_0
                    end
            end,
            'sum_chars$patina_loop_0'(_iter@4_1, _total@1_1)
    end.

sum_chars(_s@0_0) ->
    _total@1_0 = 0,
    _iter@4_0 = begin
                    _self@3_0 = begin _self@2_0 = _s@0_0, _self@2_0 end,
                    _self@3_0
                end,
    _total@1_1 = 'sum_chars$patina_loop_0'(_iter@4_0,
                                           _total@1_0),
    _total@1_1.

'sum_chars_not_inlined$patina_loop_0'(_iter@4_0,
                                      _total@2_0, _witness_Iterator@1_0) ->
    case [] of
        {'$patina_label_0', _total@2_2} -> _total@2_2;
        _ ->
            case
                'core::iter::Iterator::next<for_str_match_context::Chars>'(_witness_Iterator@1_0,
                                                                           _iter@4_0)
                of
                nil ->
                    _branch_value@8_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _total@2_0),
                                            []
                                        end,
                    _iter@4_1 = _iter@4_0,
                    _total@2_1 = _total@2_0,
                    _branch_value@8_0;
                _value@7_0 = {_c@5_0, _next@6_0} ->
                    _iter@4_1 = _next@6_0,
                    _total@2_1 = _total@2_0 + _c@5_0,
                    {}
            end,
            'sum_chars_not_inlined$patina_loop_0'(_iter@4_1,
                                                  _total@2_1,
                                                  _witness_Iterator@1_0)
    end.

sum_chars_not_inlined(_s@0_0) ->
    _witness_Iterator@1_0 =
        'core::iter::Iterator::$patina_witness<for_str_match_context::Chars>'(),
    _total@2_0 = 0,
    _iter@4_0 = begin _self@3_0 = _s@0_0, _self@3_0 end,
    _total@2_1 =
        'sum_chars_not_inlined$patina_loop_0'(_iter@4_0,
                                              _total@2_0,
                                              _witness_Iterator@1_0),
    _total@2_1.
