-file("tests/ui/src/generics/witness/loop_witness.pt",
      25).

-module('Elixir.Patina.LoopWitness.Pair').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'loop_witness::Score::score<loop_witness::Pair<_>>'/2,
         'loop_witness::Score::$patina_witness<loop_witness::Pair<_>>'/1]).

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

'loop_witness::Score::score<loop_witness::Pair<_>>$patina_loop_0'(_total@6_0,
                                                                  _fn_Score_score@5_0,
                                                                  _witness_Score@3_0,
                                                                  _self@1_0) ->
    case [] of
        {'$patina_label_0', _total@6_2} -> _total@6_2;
        _ ->
            _total@6_1 = _total@6_0 +
                             (_fn_Score_score@5_0(_witness_Score@3_0,
                                                  erlang:element(2, _self@1_0))
                                  +
                                  _fn_Score_score@5_0(_witness_Score@3_0,
                                                      erlang:element(3,
                                                                     _self@1_0))),
            '$patina_marker':jump('$patina_label_0', _total@6_1),
            [],
            'loop_witness::Score::score<loop_witness::Pair<_>>$patina_loop_0'(_total@6_1,
                                                                              _fn_Score_score@5_0,
                                                                              _witness_Score@3_0,
                                                                              _self@1_0)
    end.

'loop_witness::Score::score<loop_witness::Pair<_>>'(_witness_Score@0_0,
                                                    _self@1_0) ->
    _where_Score@2_0 = erlang:element(3,
                                      _witness_Score@0_0),
    _witness_Score@3_0 = erlang:element(1,
                                        _where_Score@2_0),
    _vtable_Score@4_0 = erlang:element(1,
                                       _witness_Score@3_0),
    _fn_Score_score@5_0 = erlang:element(1,
                                         _vtable_Score@4_0),
    _total@6_0 = 0,
    _total@6_1 =
        'loop_witness::Score::score<loop_witness::Pair<_>>$patina_loop_0'(_total@6_0,
                                                                          _fn_Score_score@5_0,
                                                                          _witness_Score@3_0,
                                                                          _self@1_0),
    _total@6_1.

'loop_witness::Score::$patina_witness<loop_witness::Pair<_>>'(_witnesses_where_Score@0_0) ->
    {{fun 'Elixir.Patina.LoopWitness.Pair':'loop_witness::Score::score<loop_witness::Pair<_>>'/2,
      fun 'Elixir.Patina.LoopWitness':'loop_witness::Score::loop_in_default'/3},
     {},
     _witnesses_where_Score@0_0}.
