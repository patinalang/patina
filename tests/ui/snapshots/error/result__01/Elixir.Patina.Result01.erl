-file("tests/ui/src/error/result__01.pt", 4).

-module('Elixir.Patina.Result01').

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

multiply(_first_number_str@0_0,
         _second_number_str@1_0) ->
    _first_number@8_0 = begin
                            _self@6_0 = begin
                                            _self@2_0 = _first_number_str@0_0,
                                            _s@3_0 = _self@2_0,
                                            try _r@4_0 =
                                                    erlang:binary_to_integer(_s@3_0),
                                                _0@5_0 = _r@4_0,
                                                {ok, _0@5_0}
                                            catch
                                                error:badarg ->
                                                    {error,
                                                     'Elixir.Patina.Core.Prim.Int.ParseIntError'}
                                            end
                                        end,
                            case _self@6_0 of
                                {ok, _v@7_0} -> _v@7_0;
                                {error, _} ->
                                    erlang:error('Elixir.Patina.Core.Panic':new(<<"called `Result::unwrap()` on an `Err` "
                                                                                  "value"/utf8>>),
                                                 none,
                                                 [{error_info,
                                                   #{module =>
                                                         'Elixir.Patina.Core.Panic'}}])
                            end
                        end,
    _second_number@15_0 = begin
                              _self@13_0 = begin
                                               _self@9_0 =
                                                   _second_number_str@1_0,
                                               _s@10_0 = _self@9_0,
                                               try _r@11_0 =
                                                       erlang:binary_to_integer(_s@10_0),
                                                   _0@12_0 = _r@11_0,
                                                   {ok, _0@12_0}
                                               catch
                                                   error:badarg ->
                                                       {error,
                                                        'Elixir.Patina.Core.Prim.Int.ParseIntError'}
                                               end
                                           end,
                              case _self@13_0 of
                                  {ok, _v@14_0} -> _v@14_0;
                                  {error, _} ->
                                      erlang:error('Elixir.Patina.Core.Panic':new(<<"called `Result::unwrap()` on an `Err` "
                                                                                    "value"/utf8>>),
                                                   none,
                                                   [{error_info,
                                                     #{module =>
                                                           'Elixir.Patina.Core.Panic'}}])
                              end
                          end,
    _first_number@8_0 * _second_number@15_0.

main() ->
    _twenty@0_0 = multiply(<<"10"/utf8>>, <<"2"/utf8>>),
    io:put_chars(begin
                     _element@2_0 = begin
                                        _element@1_0 = io_lib:format("~ktp",
                                                                     [_twenty@0_0]),
                                        [<<"double is "/utf8>>, _element@1_0]
                                    end,
                     [_element@2_0]
                 end),
    io:nl(),
    _tt@3_0 = multiply(<<"t"/utf8>>, <<"2"/utf8>>),
    io:put_chars(begin
                     _element@5_0 = begin
                                        _element@4_0 = io_lib:format("~ktp",
                                                                     [_tt@3_0]),
                                        [<<"double is "/utf8>>, _element@4_0]
                                    end,
                     [_element@5_0]
                 end),
    io:nl(),
    {}.
