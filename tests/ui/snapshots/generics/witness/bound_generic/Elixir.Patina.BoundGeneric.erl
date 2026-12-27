-file("tests/ui/src/generics/witness/bound_generic.pt",
      1).

-module('Elixir.Patina.BoundGeneric').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'bound_generic::Bound::$patina_witness<bound_generic::Number>'/0,
         'bound_generic::Bound::b<bound_generic::Number>'/2,
         'bound_generic::Tr::$patina_witness<bound_generic::Holder<_>>'/1,
         'bound_generic::Tr::method<bound_generic::Holder<_>>'/2,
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

'bound_generic::Bound::$patina_witness<bound_generic::Number>'() ->
    {{fun 'Elixir.Patina.BoundGeneric':'bound_generic::Bound::b<bound_generic::Number>'/2},
     {},
     {}}.

'bound_generic::Bound::b<bound_generic::Number>'(_witness_Bound@0_0,
                                                 _self@1_0) ->
    io:put_chars(begin
                     _element@3_0 = begin
                                        _element@2_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Bound::b("/utf8>>,
                                         _element@2_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@3_0]
                 end),
    io:nl(),
    _self@1_0.

'bound_generic::Tr::$patina_witness<bound_generic::Holder<_>>'(_witnesses_where_Tr@0_0) ->
    {{fun 'Elixir.Patina.BoundGeneric':'bound_generic::Tr::method<bound_generic::Holder<_>>'/2},
     {},
     _witnesses_where_Tr@0_0}.

'bound_generic::Tr::method<bound_generic::Holder<_>>'(_witness_Tr@0_0,
                                                      _self@1_0) ->
    _where_Tr@2_0 = erlang:element(3, _witness_Tr@0_0),
    _witness_Bound@3_0 = erlang:element(1, _where_Tr@2_0),
    _vtable_Bound@4_0 = erlang:element(1,
                                       _witness_Bound@3_0),
    _fn_Bound_b@5_0 = erlang:element(1, _vtable_Bound@4_0),
    io:put_chars(begin
                     _element@7_0 = begin
                                        _element@6_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Tr::method("/utf8>>,
                                         _element@6_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@7_0]
                 end),
    io:nl(),
    _fn_Bound_b@5_0(_witness_Bound@3_0, _self@1_0).

call(_witnesses_where_call@0_0, _h@1_0) ->
    _witness_Bound@2_0 = erlang:element(1,
                                        _witnesses_where_call@0_0),
    _witnesses_where_Tr@3_0 = {_witness_Bound@2_0},
    _witness_Tr@4_0 =
        'bound_generic::Tr::$patina_witness<bound_generic::Holder<_>>'(_witnesses_where_Tr@3_0),
    'bound_generic::Tr::method<bound_generic::Holder<_>>'(_witness_Tr@4_0,
                                                          _h@1_0).

main() ->
    _witness_Bound@0_0 =
        'bound_generic::Bound::$patina_witness<bound_generic::Number>'(),
    _witnesses_where_call@1_0 = {_witness_Bound@0_0},
    _h@3_0 = begin _value@2_0 = 5, _value@2_0 end,
    io:put_chars(begin
                     _element@5_0 = begin
                                        _element@4_0 = io_lib:format("~ktp",
                                                                     [call(_witnesses_where_call@1_0,
                                                                           _h@3_0)]),
                                        [_element@4_0]
                                    end,
                     [_element@5_0]
                 end),
    io:nl(),
    {}.
