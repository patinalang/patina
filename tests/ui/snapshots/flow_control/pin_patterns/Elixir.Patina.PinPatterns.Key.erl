-file("tests/ui/src/flow_control/pin_patterns.pt", 98).

-module('Elixir.Patina.PinPatterns.Key').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, matches/2, prefix/2]).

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

matches(_self@0_0, _other@1_0) ->
    case _other@1_0 of
        _self@0_0 -> true;
        _ -> false
    end.

prefix(_self@0_0, _b@1_0) ->
    case _b@1_0 of
        <<_prefix@2_0:(erlang:element(3, _self@0_0))/binary,
          _/binary>> ->
            _prefix@2_0;
        _ -> <<>>
    end.
