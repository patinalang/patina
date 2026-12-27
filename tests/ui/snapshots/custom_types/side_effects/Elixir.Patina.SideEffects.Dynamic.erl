-file("tests/ui/src/custom_types/side_effects.pt", 105).

-module('Elixir.Patina.SideEffects.Dynamic').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, fields/1]).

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

fields(_value@0_0) ->
    _value@1_0 = 'Elixir.Patina.SideEffects':effect(field,
                                                    _value@0_0),
    case _value@1_0 of
        _value@2_0
            when (erlang:is_tuple(_value@2_0) andalso
                      erlang:tuple_size(_value@2_0) =:= 2)
                     andalso erlang:element(1, _value@2_0) =:= dynamic ->
            {dynamic, _value@2_0};
        _value@2_0 when erlang:is_binary(_value@2_0) ->
            {dynamic, _value@2_0};
        _value@2_0 -> _value@2_0
    end.
