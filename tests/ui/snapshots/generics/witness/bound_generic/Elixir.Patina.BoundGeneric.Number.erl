-file("tests/ui/src/generics/witness/bound_generic.pt",
      5).

-module('Elixir.Patina.BoundGeneric.Number').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'bound_generic::Bound::b<bound_generic::Number>'/2,
         'bound_generic::Bound::$patina_witness<bound_generic::Number>'/0]).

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

'bound_generic::Bound::$patina_witness<bound_generic::Number>'() ->
    {{fun 'Elixir.Patina.BoundGeneric.Number':'bound_generic::Bound::b<bound_generic::Number>'/2},
     {},
     {}}.
