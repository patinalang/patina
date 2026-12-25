-file("tests/ui/src/generics/witness/trait_argument_"
      "patterns.pt",
      1).

-module('Elixir.Patina.TraitArgumentPatterns').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         main/0,
         'trait_argument_patterns::Marker::value<trait_argument_patterns::Marked>'/2,
         'trait_argument_patterns::Marker::$patina_witness<trait_argument_patterns::Marked>'/0,
         'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::UnboundContainer>'/4,
         'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::UnboundContainer>'/0,
         'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::BoundContainer>'/4,
         'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::BoundContainer>'/1,
         'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::contains<trait_argument_patterns::NestedContainer>'/4,
         'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::$patina_witness<trait_argument_patterns::NestedContainer>'/0]).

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
    _witness_Contains@0_0 =
        'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::UnboundContainer>'(),
    _witness_Marker@1_0 =
        'trait_argument_patterns::Marker::$patina_witness<trait_argument_patterns::Marked>'(),
    _witnesses_where_Contains@2_0 = {_witness_Marker@1_0},
    _witness_Contains@3_0 =
        'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::BoundContainer>'(_witnesses_where_Contains@2_0),
    _witness_Contains@4_0 =
        'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::$patina_witness<trait_argument_patterns::NestedContainer>'(),
    io:put_chars(begin
                     _element@6_0 = begin
                                        _element@5_0 = io_lib:format("~ktp",
                                                                     ['trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::UnboundContainer>'(_witness_Contains@0_0,
                                                                                                                                                                       'Elixir.Patina.TraitArgumentPatterns.UnboundContainer',
                                                                                                                                                                       1,
                                                                                                                                                                       false)]),
                                        [_element@5_0]
                                    end,
                     [_element@6_0]
                 end),
    io:nl(),
    io:put_chars(begin
                     _element@8_0 = begin
                                        _element@7_0 = io_lib:format("~ktp",
                                                                     ['trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::BoundContainer>'(_witness_Contains@3_0,
                                                                                                                                                                     'Elixir.Patina.TraitArgumentPatterns.BoundContainer',
                                                                                                                                                                     1,
                                                                                                                                                                     2)]),
                                        [_element@7_0]
                                    end,
                     [_element@8_0]
                 end),
    io:nl(),
    io:put_chars(begin
                     _element@10_0 = begin
                                         _element@9_0 = io_lib:format("~ktp",
                                                                      ['trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::contains<trait_argument_patterns::NestedContainer>'(_witness_Contains@4_0,
                                                                                                                                                                                                         'Elixir.Patina.TraitArgumentPatterns.NestedContainer',
                                                                                                                                                                                                         1,
                                                                                                                                                                                                         false)]),
                                         [_element@9_0]
                                     end,
                     [_element@10_0]
                 end),
    io:nl(),
    {}.

'trait_argument_patterns::Marker::value<trait_argument_patterns::Marked>'(_witness_Marker@0_0,
                                                                          _self@1_0) ->
    io:put_chars(begin
                     _element@3_0 = begin
                                        _element@2_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Marker::value("/utf8>>,
                                         _element@2_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@3_0]
                 end),
    io:nl(),
    _self@1_0.

'trait_argument_patterns::Marker::$patina_witness<trait_argument_patterns::Marked>'() ->
    {{fun 'Elixir.Patina.TraitArgumentPatterns':'trait_argument_patterns::Marker::value<trait_argument_patterns::Marked>'/2},
     {},
     {}}.

'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::UnboundContainer>'(_witness_Contains@0_0,
                                                                                                 _self@1_0,
                                                                                                 _a@2_0,
                                                                                                 _b@3_0) ->
    io:put_chars(begin
                     _element@7_0 = begin
                                        _element@4_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        _element@5_0 = io_lib:format("~ktp",
                                                                     [_a@2_0]),
                                        _element@6_0 = io_lib:format("~ktp",
                                                                     [_b@3_0]),
                                        [<<"UnboundContainer::contains("/utf8>>,
                                         _element@4_0,
                                         <<", "/utf8>>,
                                         _element@5_0,
                                         <<", "/utf8>>,
                                         _element@6_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@7_0]
                 end),
    io:nl(),
    true.

'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::UnboundContainer>'() ->
    {{fun 'Elixir.Patina.TraitArgumentPatterns':'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::UnboundContainer>'/4},
     {},
     {}}.

'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::BoundContainer>'(_witness_Contains@0_0,
                                                                                               _self@1_0,
                                                                                               _a@2_0,
                                                                                               _value@3_0) ->
    _where_Contains@4_0 = erlang:element(3,
                                         _witness_Contains@0_0),
    _witness_Marker@5_0 = erlang:element(1,
                                         _where_Contains@4_0),
    _vtable_Marker@6_0 = erlang:element(1,
                                        _witness_Marker@5_0),
    _fn_Marker_value@7_0 = erlang:element(1,
                                          _vtable_Marker@6_0),
    io:put_chars(begin
                     _element@11_0 = begin
                                         _element@8_0 = io_lib:format("~ktp",
                                                                      [_self@1_0]),
                                         _element@9_0 = io_lib:format("~ktp",
                                                                      [_a@2_0]),
                                         _element@10_0 = io_lib:format("~ktp",
                                                                       [_value@3_0]),
                                         [<<"BoundContainer::contains("/utf8>>,
                                          _element@8_0,
                                          <<", "/utf8>>,
                                          _element@9_0,
                                          <<", "/utf8>>,
                                          _element@10_0,
                                          <<")"/utf8>>]
                                     end,
                     [_element@11_0]
                 end),
    io:nl(),
    _fn_Marker_value@7_0(_witness_Marker@5_0, _value@3_0) >
        0.

'trait_argument_patterns::Contains<int, _>::$patina_witness<trait_argument_patterns::BoundContainer>'(_witnesses_where_Contains@0_0) ->
    {{fun 'Elixir.Patina.TraitArgumentPatterns':'trait_argument_patterns::Contains<int, _>::contains<trait_argument_patterns::BoundContainer>'/4},
     {},
     _witnesses_where_Contains@0_0}.

'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::contains<trait_argument_patterns::NestedContainer>'(_witness_Contains@0_0,
                                                                                                                                  _self@1_0,
                                                                                                                                  _a@2_0,
                                                                                                                                  _wrapped@3_0) ->
    io:put_chars(begin
                     _element@7_0 = begin
                                        _element@4_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        _element@5_0 = io_lib:format("~ktp",
                                                                     [_a@2_0]),
                                        _element@6_0 = io_lib:format("~ktp",
                                                                     [_wrapped@3_0]),
                                        [<<"NestedContainer::contains("/utf8>>,
                                         _element@4_0,
                                         <<", "/utf8>>,
                                         _element@5_0,
                                         <<", "/utf8>>,
                                         _element@6_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@7_0]
                 end),
    io:nl(),
    true.

'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::$patina_witness<trait_argument_patterns::NestedContainer>'() ->
    {{fun 'Elixir.Patina.TraitArgumentPatterns':'trait_argument_patterns::Contains<int, trait_argument_patterns::Wrapped<_>>::contains<trait_argument_patterns::NestedContainer>'/4},
     {},
     {}}.
