-file("tests/ui/src/generics/witness/source_planning.pt",
      56).

-module('Elixir.Patina.SourcePlanning.Bounded').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'source_planning::Value::value<source_planning::Bounded<int>>'/2,
         'source_planning::Value::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Middle::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Deep::$patina_witness<source_planning::Bounded<int>>'/0,
         'source_planning::Direct::direct<source_planning::Bounded<_>>'/2,
         'source_planning::Direct::$patina_witness<source_planning::Bounded<_>>'/1]).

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

'source_planning::Value::value<source_planning::Bounded<int>>'(_witness_Value@0_0,
                                                               _self@1_0) ->
    30.

'source_planning::Value::$patina_witness<source_planning::Bounded<int>>'() ->
    {{fun 'Elixir.Patina.SourcePlanning.Bounded':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
     {},
     {}}.

'source_planning::Middle::$patina_witness<source_planning::Bounded<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning.Bounded':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
     {_witness_Value@0_0},
     {}}.

'source_planning::Deep::$patina_witness<source_planning::Bounded<int>>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.SourcePlanning.Bounded':'source_planning::Value::value<source_planning::Bounded<int>>'/2},
         {},
         {}},
    _witness_Middle@1_0 =
        {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Middle::middle'/2},
         {_witness_Value@0_0},
         {}},
    {{fun 'Elixir.Patina.SourcePlanning':'source_planning::Deep::deep'/2},
     {_witness_Middle@1_0},
     {}}.

'source_planning::Direct::direct<source_planning::Bounded<_>>'(_witness_Direct@0_0,
                                                               _self@1_0) ->
    _where_Direct@2_0 = erlang:element(3,
                                       _witness_Direct@0_0),
    _witness_Value@3_0 = erlang:element(1,
                                        _where_Direct@2_0),
    _vtable_Value@4_0 = erlang:element(1,
                                       _witness_Value@3_0),
    _fn_Value_value@5_0 = erlang:element(1,
                                         _vtable_Value@4_0),
    _fn_Value_value@5_0(_witness_Value@3_0, _self@1_0).

'source_planning::Direct::$patina_witness<source_planning::Bounded<_>>'(_witnesses_where_Direct@0_0) ->
    _witness_Value@1_0 = erlang:element(1,
                                        _witnesses_where_Direct@0_0),
    {{fun 'Elixir.Patina.SourcePlanning.Bounded':'source_planning::Direct::direct<source_planning::Bounded<_>>'/2},
     {_witness_Value@1_0},
     _witnesses_where_Direct@0_0}.
