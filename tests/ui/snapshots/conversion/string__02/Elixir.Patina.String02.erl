-file("tests/ui/src/conversion/string__02.pt", 4).

-module('Elixir.Patina.String02').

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
    _parsed@6_0 = begin
                      _self@4_0 = begin
                                      _self@0_0 = <<"5"/utf8>>,
                                      _s@1_0 = _self@0_0,
                                      try _r@2_0 =
                                              erlang:binary_to_integer(_s@1_0),
                                          _0@3_0 = _r@2_0,
                                          {ok, _0@3_0}
                                      catch
                                          error:badarg ->
                                              {error,
                                               'Elixir.Patina.Core.Prim.Int.ParseIntError'}
                                      end
                                  end,
                      case _self@4_0 of
                          {ok, _v@5_0} -> _v@5_0;
                          {error, _} ->
                              erlang:error('Elixir.Patina.Core.Panic':new(<<"called `Result::unwrap()` on an `Err` "
                                                                            "value"/utf8>>),
                                           none,
                                           [{error_info,
                                             #{module =>
                                                   'Elixir.Patina.Core.Panic'}}])
                      end
                  end,
    _turbo_parsed@13_0 = begin
                             _self@11_0 = begin
                                              _self@7_0 = <<"10"/utf8>>,
                                              _s@8_0 = _self@7_0,
                                              try _r@9_0 =
                                                      erlang:binary_to_integer(_s@8_0),
                                                  _0@10_0 = _r@9_0,
                                                  {ok, _0@10_0}
                                              catch
                                                  error:badarg ->
                                                      {error,
                                                       'Elixir.Patina.Core.Prim.Int.ParseIntError'}
                                              end
                                          end,
                             case _self@11_0 of
                                 {ok, _v@12_0} -> _v@12_0;
                                 {error, _} ->
                                     erlang:error('Elixir.Patina.Core.Panic':new(<<"called `Result::unwrap()` on an `Err` "
                                                                                   "value"/utf8>>),
                                                  none,
                                                  [{error_info,
                                                    #{module =>
                                                          'Elixir.Patina.Core.Panic'}}])
                             end
                         end,
    _sum@14_0 = _parsed@6_0 + _turbo_parsed@13_0,
    io:put_chars(begin
                     _element@16_0 = begin
                                         _element@15_0 = io_lib:format("~ktp",
                                                                       [_sum@14_0]),
                                         [<<"Sum: "/utf8>>, _element@15_0]
                                     end,
                     [_element@16_0]
                 end),
    io:nl(),
    {}.
