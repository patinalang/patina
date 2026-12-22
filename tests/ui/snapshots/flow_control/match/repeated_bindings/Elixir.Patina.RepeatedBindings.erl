-file("tests/ui/src/flow_control/match/repeated_bind"
      "ings.pt",
      1).

-module('Elixir.Patina.RepeatedBindings').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         pair/1,
         exhaustive/1,
         bytes/1,
         head_equals_tail/1]).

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

pair(_pair@0_0) ->
    case _pair@0_0 of
        {_x@1_0, _x@1_0} -> _x@1_0;
        _ -> -1
    end.

exhaustive(_pair@0_0) ->
    case [] of
        {'$patina_label_0', _x@2_0} -> _x@2_0;
        _ ->
            case _pair@0_0 of
                {_x@1_0, _x@1_0} ->
                    '$patina_marker':jump('$patina_label_0', _x@1_0),
                    [];
                {_, _x@1_0} ->
                    '$patina_marker':jump('$patina_label_0', _x@1_0),
                    []
            end
    end.

bytes(_b@0_0) ->
    case [] of
        {'$patina_label_0', _jump_value@3_0} -> _jump_value@3_0;
        _ ->
            _x@1_0 = {},
            case _b@0_0 of
                <<_x@1_1:8/integer, _x@1_1:8/integer>> -> {};
                _ ->
                    _branch_value@2_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  -1),
                                            []
                                        end,
                    _x@1_1 = _x@1_0,
                    _branch_value@2_0
            end,
            _x@1_1
    end.

head_equals_tail(_value@0_0) ->
    case _value@0_0 of
        [_xs@1_0 | _xs@1_0 = _] when erlang:is_list(_xs@1_0) ->
            true;
        _ -> false
    end.
