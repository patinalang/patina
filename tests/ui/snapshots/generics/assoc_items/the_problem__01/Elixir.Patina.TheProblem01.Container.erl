-file("tests/ui/src/generics/assoc_items/the_problem"
      "__01.pt",
      4).

-module('Elixir.Patina.TheProblem01.Container').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'the_problem__01::Contains<int, int>::contains'/4,
         'the_problem__01::Contains<int, int>::first'/2,
         'the_problem__01::Contains<int, int>::last'/2,
         'the_problem__01::Contains<int, int>::$patina_witness'/0]).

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

'the_problem__01::Contains<int, int>::contains'(_witness_Contains@0_0,
                                                _self@1_0, _number_1@2_0,
                                                _number_2@3_0) ->
    erlang:element(2, _self@1_0) =:= _number_1@2_0 andalso
        erlang:element(3, _self@1_0) =:= _number_2@3_0.

'the_problem__01::Contains<int, int>::first'(_witness_Contains@0_0,
                                             _self@1_0) ->
    erlang:element(2, _self@1_0).

'the_problem__01::Contains<int, int>::last'(_witness_Contains@0_0,
                                            _self@1_0) ->
    erlang:element(3, _self@1_0).

'the_problem__01::Contains<int, int>::$patina_witness'() ->
    {{fun 'Elixir.Patina.TheProblem01.Container':'the_problem__01::Contains<int, int>::contains'/4,
      fun 'Elixir.Patina.TheProblem01.Container':'the_problem__01::Contains<int, int>::first'/2,
      fun 'Elixir.Patina.TheProblem01.Container':'the_problem__01::Contains<int, int>::last'/2},
     {},
     {}}.
