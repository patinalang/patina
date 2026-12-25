-file("tests/ui/src/trait/disambiguated_names.pt", 1).

-module('Elixir.Patina.DisambiguatedNames').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         sibling_blocks/0,
         'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo>::from<disambiguated_names::Celsius>'/2,
         'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo>::$patina_witness<disambiguated_names::Celsius>'/0,
         'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo>'/2,
         'disambiguated_names::Show::$patina_witness<disambiguated_names::sibling_blocks::Foo>'/0,
         'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo#1>::from<disambiguated_names::Celsius>'/2,
         'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo#1>::$patina_witness<disambiguated_names::Celsius>'/0,
         'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo#1>'/2,
         'disambiguated_names::Show::$patina_witness<disambiguated_names::sibling_blocks::Foo#1>'/0,
         'disambiguated_names::Show::show<disambiguated_names::{impl#0}::local_type::Local>'/2,
         'disambiguated_names::Show::$patina_witness<disambiguated_names::{impl#0}::local_type::Local>'/0]).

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

sibling_blocks() -> {}.

'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo>::from<disambiguated_names::Celsius>'(_witness_From@0_0,
                                                                                                          __foo@1_0) ->
    'Elixir.Patina.DisambiguatedNames.Celsius'.

'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo>::$patina_witness<disambiguated_names::Celsius>'() ->
    {{fun 'Elixir.Patina.DisambiguatedNames':'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo>::from<disambiguated_names::Celsius>'/2},
     {},
     {}}.

'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo>'(_witness_Show@0_0,
                                                                            _self@1_0) ->
    <<"a"/utf8>>.

'disambiguated_names::Show::$patina_witness<disambiguated_names::sibling_blocks::Foo>'() ->
    {{fun 'Elixir.Patina.DisambiguatedNames':'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo>'/2},
     {},
     {}}.

'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo#1>::from<disambiguated_names::Celsius>'(_witness_From@0_0,
                                                                                                            __foo@1_0) ->
    'Elixir.Patina.DisambiguatedNames.Celsius'.

'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo#1>::$patina_witness<disambiguated_names::Celsius>'() ->
    {{fun 'Elixir.Patina.DisambiguatedNames':'disambiguated_names::From<disambiguated_names::sibling_blocks::Foo#1>::from<disambiguated_names::Celsius>'/2},
     {},
     {}}.

'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo#1>'(_witness_Show@0_0,
                                                                              _self@1_0) ->
    <<"b"/utf8>>.

'disambiguated_names::Show::$patina_witness<disambiguated_names::sibling_blocks::Foo#1>'() ->
    {{fun 'Elixir.Patina.DisambiguatedNames':'disambiguated_names::Show::show<disambiguated_names::sibling_blocks::Foo#1>'/2},
     {},
     {}}.

'disambiguated_names::Show::show<disambiguated_names::{impl#0}::local_type::Local>'(_witness_Show@0_0,
                                                                                    _self@1_0) ->
    <<"local"/utf8>>.

'disambiguated_names::Show::$patina_witness<disambiguated_names::{impl#0}::local_type::Local>'() ->
    {{fun 'Elixir.Patina.DisambiguatedNames':'disambiguated_names::Show::show<disambiguated_names::{impl#0}::local_type::Local>'/2},
     {},
     {}}.
