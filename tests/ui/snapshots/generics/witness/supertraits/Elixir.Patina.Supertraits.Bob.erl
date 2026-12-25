-file("tests/ui/src/generics/witness/supertraits.pt",
      3).

-module('Elixir.Patina.Supertraits.Bob').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'supertraits::Named::name<supertraits::Bob>'/2,
         'supertraits::Named::$patina_witness<supertraits::Bob>'/0,
         'supertraits::Greet::greeting<supertraits::Bob>'/2,
         'supertraits::Greet::$patina_witness<supertraits::Bob>'/0,
         'supertraits::Loud::$patina_witness<supertraits::Bob>'/0]).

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

'supertraits::Named::name<supertraits::Bob>'(_witness_Named@0_0,
                                             _self@1_0) ->
    <<"Bob"/utf8>>.

'supertraits::Named::$patina_witness<supertraits::Bob>'() ->
    {{fun 'Elixir.Patina.Supertraits.Bob':'supertraits::Named::name<supertraits::Bob>'/2},
     {},
     {}}.

'supertraits::Greet::greeting<supertraits::Bob>'(_witness_Greet@0_0,
                                                 _self@1_0) ->
    <<"Hi"/utf8>>.

'supertraits::Greet::$patina_witness<supertraits::Bob>'() ->
    _witness_Named@0_0 =
        {{fun 'Elixir.Patina.Supertraits.Bob':'supertraits::Named::name<supertraits::Bob>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.Supertraits.Bob':'supertraits::Greet::greeting<supertraits::Bob>'/2,
      fun 'Elixir.Patina.Supertraits':'supertraits::Greet::calls_supertrait'/2},
     {_witness_Named@0_0},
     {}}.

'supertraits::Loud::$patina_witness<supertraits::Bob>'() ->
    _witness_Named@0_0 =
        {{fun 'Elixir.Patina.Supertraits.Bob':'supertraits::Named::name<supertraits::Bob>'/2},
         {},
         {}},
    _witness_Greet@1_0 =
        {{fun 'Elixir.Patina.Supertraits.Bob':'supertraits::Greet::greeting<supertraits::Bob>'/2,
          fun 'Elixir.Patina.Supertraits':'supertraits::Greet::calls_supertrait'/2},
         {_witness_Named@0_0},
         {}},
    {{fun 'Elixir.Patina.Supertraits':'supertraits::Loud::shout'/2},
     {_witness_Greet@1_0},
     {}}.
