-file("tests/ui/src/error/option_unwrap/question_mar"
      "k__02.pt",
      4).

-module('Elixir.Patina.QuestionMark02.Person').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, work_phone_area_code/1]).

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

work_phone_area_code(_self@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@23_0} ->
            _jump_value@23_0;
        _ ->
            erlang:element(2,
                           case [] of
                               {'$patina_label_3', _residual@20_0} ->
                                   _jump_value@22_0 = begin
                                                          __residual@21_0 =
                                                              _residual@20_0,
                                                          nil
                                                      end,
                                   '$patina_marker':jump('$patina_label_0',
                                                         _jump_value@22_0),
                                   [];
                               _ ->
                                   case [] of
                                       {'$patina_label_4', _val@19_0} ->
                                           _val@19_0;
                                       _ ->
                                           _self@12_0 = case [] of
                                                            {'$patina_label_1',
                                                             _residual@9_0} ->
                                                                _jump_value@11_0 =
                                                                    begin
                                                                        __residual@10_0 =
                                                                            _residual@9_0,
                                                                        nil
                                                                    end,
                                                                '$patina_marker':jump('$patina_label_0',
                                                                                      _jump_value@11_0),
                                                                [];
                                                            _ ->
                                                                case [] of
                                                                    {'$patina_label_2',
                                                                     _val@8_0} ->
                                                                        _val@8_0;
                                                                    _ ->
                                                                        _self@1_0 =
                                                                            _self@0_0,
                                                                        case
                                                                            _self@1_0
                                                                            of
                                                                            {some,
                                                                             _value@2_0} ->
                                                                                case
                                                                                    {continue,
                                                                                     _value@2_0}
                                                                                    of
                                                                                    {break,
                                                                                     _residual@4_0} ->
                                                                                        '$patina_marker':jump('$patina_label_1',
                                                                                                              _residual@4_0),
                                                                                        [];
                                                                                    {continue,
                                                                                     _val@5_0} ->
                                                                                        '$patina_marker':jump('$patina_label_2',
                                                                                                              _val@5_0),
                                                                                        []
                                                                                end;
                                                                            _value@3_0 =
                                                                                _value@2_0
                                                                                when
                                                                                  not
                                                                                      (_value@3_0
                                                                                           =:=
                                                                                           nil) ->
                                                                                case
                                                                                    {continue,
                                                                                     _value@2_0}
                                                                                    of
                                                                                    {break,
                                                                                     _residual@4_0} ->
                                                                                        '$patina_marker':jump('$patina_label_1',
                                                                                                              _residual@4_0),
                                                                                        [];
                                                                                    {continue,
                                                                                     _val@5_0} ->
                                                                                        '$patina_marker':jump('$patina_label_2',
                                                                                                              _val@5_0),
                                                                                        []
                                                                                end;
                                                                            nil ->
                                                                                case
                                                                                    {break,
                                                                                     nil}
                                                                                    of
                                                                                    {break,
                                                                                     _residual@6_0} ->
                                                                                        '$patina_marker':jump('$patina_label_1',
                                                                                                              _residual@6_0),
                                                                                        [];
                                                                                    {continue,
                                                                                     _val@7_0} ->
                                                                                        '$patina_marker':jump('$patina_label_2',
                                                                                                              _val@7_0),
                                                                                        []
                                                                                end
                                                                        end
                                                                end
                                                        end,
                                           case _self@12_0 of
                                               _value@14_0 = _value@13_0
                                                   when
                                                     (erlang:is_tuple(_value@14_0)
                                                          andalso
                                                          erlang:tuple_size(_value@14_0)
                                                              =:= 3)
                                                         andalso
                                                         erlang:element(1,
                                                                        _value@14_0)
                                                             =:=
                                                             'Elixir.Patina.QuestionMark02.PhoneNumber' ->
                                                   case {continue, _value@13_0}
                                                       of
                                                       {break,
                                                        _residual@15_0} ->
                                                           '$patina_marker':jump('$patina_label_3',
                                                                                 _residual@15_0),
                                                           [];
                                                       {continue, _val@16_0} ->
                                                           '$patina_marker':jump('$patina_label_4',
                                                                                 _val@16_0),
                                                           []
                                                   end;
                                               nil ->
                                                   case {break, nil} of
                                                       {break,
                                                        _residual@17_0} ->
                                                           '$patina_marker':jump('$patina_label_3',
                                                                                 _residual@17_0),
                                                           [];
                                                       {continue, _val@18_0} ->
                                                           '$patina_marker':jump('$patina_label_4',
                                                                                 _val@18_0),
                                                           []
                                                   end
                                           end
                                   end
                           end)
    end.
