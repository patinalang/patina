-file("tests/ui/src/generics/witness/forward.pt", 1).

-module('Elixir.Patina.Forward').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'forward::Tr::$patina_witness<forward::S>'/0,
         'forward::Tr::method<forward::S>'/2,
         main/0]).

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

a(_witnesses_where_a@0_0, _x@1_0) ->
    _witness_Tr@2_0 = erlang:element(1,
                                     _witnesses_where_a@0_0),
    _witnesses_where_b@3_0 = {_witness_Tr@2_0},
    b(_witnesses_where_b@3_0, _x@1_0).

b(_witnesses_where_b@0_0, _x@1_0) ->
    _witness_Tr@2_0 = erlang:element(1,
                                     _witnesses_where_b@0_0),
    _vtable_Tr@3_0 = erlang:element(1, _witness_Tr@2_0),
    _fn_Tr_method@4_0 = erlang:element(1, _vtable_Tr@3_0),
    _fn_Tr_method@4_0(_witness_Tr@2_0, _x@1_0).

'forward::Tr::$patina_witness<forward::S>'() ->
    {{fun 'Elixir.Patina.Forward':'forward::Tr::method<forward::S>'/2},
     {},
     {}}.

'forward::Tr::method<forward::S>'(_witness_Tr@0_0,
                                  _self@1_0) ->
    io:put_chars(begin
                     _element@3_0 = begin
                                        _element@2_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Tr::method("/utf8>>,
                                         _element@2_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@3_0]
                 end),
    io:nl(),
    {}.

main() ->
    _witness_Tr@0_0 =
        'forward::Tr::$patina_witness<forward::S>'(),
    _witnesses_where_a@1_0 = {_witness_Tr@0_0},
    a(_witnesses_where_a@1_0, 'Elixir.Patina.Forward.S').
