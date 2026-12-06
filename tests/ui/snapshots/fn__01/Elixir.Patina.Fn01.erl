-file("tests/ui/src/fn__01.pt", 5).

-module('Elixir.Patina.Fn01').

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

main() -> fizzbuzz_to(100).

is_divisible_by(_lhs@0_0, _rhs@1_0) ->
    case [] of
        {'$patina_label_0', _jump_value@2_0} -> _jump_value@2_0;
        _ ->
            case _rhs@1_0 =:= 0 of
                true ->
                    '$patina_marker':jump('$patina_label_0', false),
                    [];
                _ -> {}
            end,
            _lhs@0_0 rem _rhs@1_0 =:= 0
    end.

fizzbuzz(_n@0_0) ->
    case is_divisible_by(_n@0_0, 15) of
        true ->
            io:put_chars([[<<"fizzbuzz"/utf8>>]]),
            io:nl(),
            {};
        _ ->
            case is_divisible_by(_n@0_0, 3) of
                true ->
                    io:put_chars([[<<"fizz"/utf8>>]]),
                    io:nl(),
                    {};
                _ ->
                    case is_divisible_by(_n@0_0, 5) of
                        true ->
                            io:put_chars([[<<"buzz"/utf8>>]]),
                            io:nl(),
                            {};
                        _ ->
                            io:put_chars(begin
                                             _element@2_0 = begin
                                                                _element@1_0 =
                                                                    io_lib:format("~ktp",
                                                                                  [_n@0_0]),
                                                                [_element@1_0]
                                                            end,
                                             [_element@2_0]
                                         end),
                            io:nl(),
                            {}
                    end
            end
    end.

fizzbuzz_to(_n@0_0) ->
    _iter@4_0 = begin
                    _self@3_0 = begin
                                    _start@1_0 = 1,
                                    _end@2_0 = _n@0_0,
                                    {'Elixir.Patina.Core.Range.RangeInclusive',
                                     _start@1_0,
                                     _end@2_0}
                                end,
                    _self@3_0
                end,
    _iter@4_1 = fun _$patina_loop(_iter@4_0) ->
                        case [] of
                            {'$patina_label_0', _iter@4_2} -> _iter@4_2;
                            _ ->
                                case [] of
                                    {'$patina_label_1', _iter@4_1} ->
                                        '$patina_marker':jump('$patina_label_0',
                                                              _iter@4_1),
                                        [];
                                    _ ->
                                        case [] of
                                            {'$patina_label_2',
                                             _next@17_0,
                                             _n@18_0} ->
                                                _iter@4_1 = _next@17_0,
                                                fizzbuzz(_n@18_0);
                                            _ ->
                                                _branch_value@19_0 = begin
                                                                         _self@5_0 =
                                                                             _iter@4_0,
                                                                         {'Elixir.Patina.Core.Range.RangeInclusive',
                                                                          _start@6_0,
                                                                          _end@7_0} =
                                                                             _self@5_0,
                                                                         case
                                                                             _start@6_0
                                                                                 =<
                                                                                 _end@7_0
                                                                             of
                                                                             true ->
                                                                                 _0@10_0 =
                                                                                     begin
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
                                                                                 case
                                                                                     _0@10_0
                                                                                     of
                                                                                     nil ->
                                                                                         '$patina_marker':jump('$patina_label_1',
                                                                                                               _iter@4_0),
                                                                                         [];
                                                                                     _value@13_0 =
                                                                                         {_n@11_0,
                                                                                          _next@12_0} ->
                                                                                         '$patina_marker':jump('$patina_label_2',
                                                                                                               _next@12_0,
                                                                                                               _n@11_0),
                                                                                         []
                                                                                 end;
                                                                             _ ->
                                                                                 case
                                                                                     nil
                                                                                     of
                                                                                     nil ->
                                                                                         '$patina_marker':jump('$patina_label_1',
                                                                                                               _iter@4_0),
                                                                                         [];
                                                                                     _value@16_0 =
                                                                                         {_n@14_0,
                                                                                          _next@15_0} ->
                                                                                         '$patina_marker':jump('$patina_label_2',
                                                                                                               _next@15_0,
                                                                                                               _n@14_0),
                                                                                         []
                                                                                 end
                                                                         end
                                                                     end,
                                                _iter@4_1 = _iter@4_0,
                                                _branch_value@19_0
                                        end
                                end,
                                _$patina_loop(_iter@4_1)
                        end
                end(_iter@4_0),
    {}.
