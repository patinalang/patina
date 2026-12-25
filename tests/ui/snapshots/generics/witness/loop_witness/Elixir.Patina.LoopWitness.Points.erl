-file("tests/ui/src/generics/witness/loop_witness.pt",
      15).

-module('Elixir.Patina.LoopWitness.Points').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'loop_witness::Score::score<loop_witness::Points>'/2,
         'loop_witness::Score::$patina_witness<loop_witness::Points>'/0]).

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

'loop_witness::Score::score<loop_witness::Points>'(_witness_Score@0_0,
                                                   _self@1_0) ->
    _self@1_0.

'loop_witness::Score::$patina_witness<loop_witness::Points>'() ->
    {{fun 'Elixir.Patina.LoopWitness.Points':'loop_witness::Score::score<loop_witness::Points>'/2,
      fun 'Elixir.Patina.LoopWitness':'loop_witness::Score::loop_in_default'/3},
     {},
     {}}.
