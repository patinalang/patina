-file("tests/ui/src/custom_types/enum__03.pt", 4).

-module('Elixir.Patina.Enum03.VeryVerboseEnumOfThingsToDoWithNumbers').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1]).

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

run(_self@0_0, _x@1_0, _y@2_0) ->
    case _self@0_0 of
        'Elixir.Patina.Enum03.VeryVerboseEnumOfThingsToDoWithNumbers.Add' ->
            _x@1_0 + _y@2_0;
        'Elixir.Patina.Enum03.VeryVerboseEnumOfThingsToDoWithNumbers.Subtract' ->
            _x@1_0 - _y@2_0
    end.
