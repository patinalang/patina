-file("tests/ui/src/trait__01.pt", 4).

-module('Elixir.Patina.Trait01.Sheep').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1, is_naked/1, shear/1]).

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

is_naked(_self@0_0) -> erlang:element(2, _self@0_0).

shear(_self@0_0) ->
    _witness_Animal@1_0 =
        'Elixir.Patina.Trait01':'trait__01::Animal::$patina_witness<trait__01::Sheep>'(),
    case is_naked(_self@0_0) of
        true ->
            io:put_chars(begin
                             _element@3_0 = begin
                                                _element@2_0 =
                                                    'Elixir.Patina.Trait01':'trait__01::Animal::name<trait__01::Sheep>'(_witness_Animal@1_0,
                                                                                                                        _self@0_0),
                                                [_element@2_0,
                                                 <<" is already naked..."/utf8>>]
                                            end,
                             [_element@3_0]
                         end),
            io:nl(),
            _self@0_0;
        _ ->
            io:put_chars(begin
                             _element@5_0 = begin
                                                _element@4_0 = erlang:element(3,
                                                                              _self@0_0),
                                                [_element@4_0,
                                                 <<" gets a haircut!"/utf8>>]
                                            end,
                             [_element@5_0]
                         end),
            io:nl(),
            erlang:setelement(2, _self@0_0, true)
    end.
