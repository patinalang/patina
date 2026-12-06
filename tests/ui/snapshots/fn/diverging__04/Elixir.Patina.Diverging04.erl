-file("tests/ui/src/fn/diverging__04.pt", 4).

-module('Elixir.Patina.Diverging04').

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

main() ->
    io:put_chars(begin
                     _element@1_0 = begin
                                        _element@0_0 = io_lib:format("~ktp",
                                                                     ['main::sum_odd_numbers'(9)]),
                                        [<<"Sum of odd numbers up to 9 (excluding): "/utf8>>,
                                         _element@0_0]
                                    end,
                     [_element@1_0]
                 end),
    io:nl(),
    {}.

'main::sum_odd_numbers'(_up_to@0_0) ->
    _acc@1_0 = 0,
    _iter@3_0 = begin
                    _self@2_0 = {'Elixir.Patina.Core.Range.Range',
                                 0,
                                 _up_to@0_0},
                    _self@2_0
                end,
    {_iter@3_1, _acc@1_1} = fun _$patina_loop(_iter@3_0,
                                              _acc@1_0) ->
                                    case [] of
                                        {'$patina_label_0',
                                         _iter@3_2,
                                         _acc@1_2} ->
                                            {_iter@3_2, _acc@1_2};
                                        _ ->
                                            case [] of
                                                {'$patina_label_1',
                                                 _iter@3_1,
                                                 _acc@1_1} ->
                                                    {};
                                                _ ->
                                                    case [] of
                                                        {'$patina_label_2',
                                                         _iter@3_1,
                                                         _acc@1_1} ->
                                                            '$patina_marker':jump('$patina_label_0',
                                                                                  _iter@3_1,
                                                                                  _acc@1_1),
                                                            [];
                                                        _ ->
                                                            case [] of
                                                                {'$patina_label_3',
                                                                 _next@16_0,
                                                                 _i@17_0} ->
                                                                    _iter@3_1 =
                                                                        _next@16_0,
                                                                    _addition@18_0 =
                                                                        case
                                                                            _i@17_0
                                                                                rem
                                                                                2
                                                                                =:=
                                                                                1
                                                                            of
                                                                            true ->
                                                                                _i@17_0;
                                                                            false ->
                                                                                '$patina_marker':jump('$patina_label_1',
                                                                                                      _iter@3_1,
                                                                                                      _acc@1_0),
                                                                                []
                                                                        end,
                                                                    _acc@1_1 =
                                                                        _acc@1_0
                                                                            +
                                                                            _addition@18_0,
                                                                    {};
                                                                _ ->
                                                                    _branch_value@19_0 =
                                                                        begin
                                                                            _self@4_0 =
                                                                                _iter@3_0,
                                                                            {'Elixir.Patina.Core.Range.Range',
                                                                             _start@5_0,
                                                                             _end@6_0} =
                                                                                _self@4_0,
                                                                            case
                                                                                _start@5_0
                                                                                    <
                                                                                    _end@6_0
                                                                                of
                                                                                true ->
                                                                                    _0@9_0 =
                                                                                        begin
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
                                                                                    case
                                                                                        _0@9_0
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _iter@3_0,
                                                                                                                  _acc@1_0),
                                                                                            [];
                                                                                        _value@12_0 =
                                                                                            {_i@10_0,
                                                                                             _next@11_0} ->
                                                                                            '$patina_marker':jump('$patina_label_3',
                                                                                                                  _next@11_0,
                                                                                                                  _i@10_0),
                                                                                            []
                                                                                    end;
                                                                                _ ->
                                                                                    case
                                                                                        nil
                                                                                        of
                                                                                        nil ->
                                                                                            '$patina_marker':jump('$patina_label_2',
                                                                                                                  _iter@3_0,
                                                                                                                  _acc@1_0),
                                                                                            [];
                                                                                        _value@15_0 =
                                                                                            {_i@13_0,
                                                                                             _next@14_0} ->
                                                                                            '$patina_marker':jump('$patina_label_3',
                                                                                                                  _next@14_0,
                                                                                                                  _i@13_0),
                                                                                            []
                                                                                    end
                                                                            end
                                                                        end,
                                                                    _iter@3_1 =
                                                                        _iter@3_0,
                                                                    _acc@1_1 =
                                                                        _acc@1_0,
                                                                    _branch_value@19_0
                                                            end
                                                    end
                                            end,
                                            _$patina_loop(_iter@3_1, _acc@1_1)
                                    end
                            end(_iter@3_0, _acc@1_0),
    _acc@1_1.
