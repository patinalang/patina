-file("tests/ui/src/generics/witness/assoc_bound.pt",
      50).

-module('Elixir.Patina.AssocBound.Wrapper').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'assoc_bound::Family::$patina_type::Plain<assoc_bound::Wrapper>'/1,
         'assoc_bound::Family::$patina_type::Member<assoc_bound::Wrapper>'/2,
         'assoc_bound::Family::plain<assoc_bound::Wrapper>'/3,
         'assoc_bound::Family::member<assoc_bound::Wrapper>'/4,
         'assoc_bound::Family::$patina_witness<assoc_bound::Wrapper>'/0]).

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

'assoc_bound::Family::$patina_type::Plain<assoc_bound::Wrapper>'(_witness_Family@0_0) ->
    _witness_Show@1_0 =
        {{fun 'Elixir.Patina.AssocBound.$impl.Core.Int':'assoc_bound::Show::show<int>'/2},
         {},
         {}},
    {_witness_Show@1_0}.

'assoc_bound::Family::$patina_type::Member<assoc_bound::Wrapper>'(_witness_Family@0_0,
                                                                  _witnesses_where_Family_Member@1_0) ->
    _witness_Show@2_0 = erlang:element(1,
                                       _witnesses_where_Family_Member@1_0),
    _witness_Show@3_0 =
        {{fun 'Elixir.Patina.AssocBound.Pair':'assoc_bound::Show::show<assoc_bound::Pair<_>>'/2},
         {},
         {_witness_Show@2_0}},
    {_witness_Show@3_0}.

'assoc_bound::Family::plain<assoc_bound::Wrapper>'(_witness_Family@0_0,
                                                   _self@1_0, __t@2_0) ->
    7.

'assoc_bound::Family::member<assoc_bound::Wrapper>'(_witness_Family@0_0,
                                                    _witnesses_where_Family_member@1_0,
                                                    _self@2_0, _t@3_0) ->
    _t@3_0.

'assoc_bound::Family::$patina_witness<assoc_bound::Wrapper>'() ->
    {{fun 'Elixir.Patina.AssocBound.Wrapper':'assoc_bound::Family::$patina_type::Plain<assoc_bound::Wrapper>'/1,
      fun 'Elixir.Patina.AssocBound.Wrapper':'assoc_bound::Family::$patina_type::Member<assoc_bound::Wrapper>'/2,
      fun 'Elixir.Patina.AssocBound.Wrapper':'assoc_bound::Family::plain<assoc_bound::Wrapper>'/3,
      fun 'Elixir.Patina.AssocBound.Wrapper':'assoc_bound::Family::member<assoc_bound::Wrapper>'/4},
     {},
     {}}.
