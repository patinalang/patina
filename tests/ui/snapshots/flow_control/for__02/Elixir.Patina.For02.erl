-file("tests/ui/src/flow_control/for__02.pt", 4).

-module('Elixir.Patina.For02').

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
    _iter@3_0 = begin
                    _self@2_0 = begin
                                    _start@0_0 = 1,
                                    _end@1_0 = 100,
                                    {'Elixir.Patina.Core.Range.RangeInclusive',
                                     _start@0_0,
                                     _end@1_0}
                                end,
                    _self@2_0
                end,
    _iter@3_1 = fun _$patina_loop(_iter@3_0) ->
                        case [] of
                            {'$patina_label_0', _iter@3_2} -> _iter@3_2;
                            _ ->
                                case [] of
                                    {'$patina_label_1', _iter@3_1} ->
                                        '$patina_marker':jump('$patina_label_0',
                                                              _iter@3_1),
                                        [];
                                    _ ->
                                        case [] of
                                            {'$patina_label_2',
                                             _next@16_0,
                                             _n@17_0} ->
                                                _iter@3_1 = _next@16_0,
                                                case _n@17_0 rem 15 =:= 0 of
                                                    true ->
                                                        io:put_chars([[<<"fizzbuzz"/utf8>>]]),
                                                        io:nl(),
                                                        {};
                                                    _ ->
                                                        case _n@17_0 rem 3 =:= 0
                                                            of
                                                            true ->
                                                                io:put_chars([[<<"fizz"/utf8>>]]),
                                                                io:nl(),
                                                                {};
                                                            _ ->
                                                                case _n@17_0 rem
                                                                         5
                                                                         =:= 0
                                                                    of
                                                                    true ->
                                                                        io:put_chars([[<<"buzz"/utf8>>]]),
                                                                        io:nl(),
                                                                        {};
                                                                    _ ->
                                                                        io:put_chars(begin
                                                                                         _element@19_0 =
                                                                                             begin
                                                                                                 _element@18_0 =
                                                                                                     io_lib:format("~ktp",
                                                                                                                   [_n@17_0]),
                                                                                                 [_element@18_0]
                                                                                             end,
                                                                                         [_element@19_0]
                                                                                     end),
                                                                        io:nl(),
                                                                        {}
                                                                end
                                                        end
                                                end;
                                            _ ->
                                                _branch_value@20_0 = begin
                                                                         _self@4_0 =
                                                                             _iter@3_0,
                                                                         {'Elixir.Patina.Core.Range.RangeInclusive',
                                                                          _start@5_0,
                                                                          _end@6_0} =
                                                                             _self@4_0,
                                                                         case
                                                                             _start@5_0
                                                                                 =<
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
                                                                                         '$patina_marker':jump('$patina_label_1',
                                                                                                               _iter@3_0),
                                                                                         [];
                                                                                     _value@12_0 =
                                                                                         {_n@10_0,
                                                                                          _next@11_0} ->
                                                                                         '$patina_marker':jump('$patina_label_2',
                                                                                                               _next@11_0,
                                                                                                               _n@10_0),
                                                                                         []
                                                                                 end;
                                                                             _ ->
                                                                                 case
                                                                                     nil
                                                                                     of
                                                                                     nil ->
                                                                                         '$patina_marker':jump('$patina_label_1',
                                                                                                               _iter@3_0),
                                                                                         [];
                                                                                     _value@15_0 =
                                                                                         {_n@13_0,
                                                                                          _next@14_0} ->
                                                                                         '$patina_marker':jump('$patina_label_2',
                                                                                                               _next@14_0,
                                                                                                               _n@13_0),
                                                                                         []
                                                                                 end
                                                                         end
                                                                     end,
                                                _iter@3_1 = _iter@3_0,
                                                _branch_value@20_0
                                        end
                                end,
                                _$patina_loop(_iter@3_1)
                        end
                end(_iter@3_0),
    {}.
