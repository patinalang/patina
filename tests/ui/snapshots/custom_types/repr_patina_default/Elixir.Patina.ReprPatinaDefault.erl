-file("tests/ui/src/custom_types/repr_patina_default.pt",
      1).

-module('Elixir.Patina.ReprPatinaDefault').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         atom_structs/0,
         default_atoms/0,
         explicit_atoms/0,
         atom_patterns/0,
         greedy_first/1,
         greedy_second/1,
         greedy_text/1,
         greedy_nil/0,
         source_order/0,
         open/1,
         classify_open/1,
         later_inferred/1,
         later_explicit/1,
         cascade/0,
         classify_cascade/1,
         wrapped/1,
         unit/0,
         newtype/1,
         record/2,
         record_value/1]).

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

atom_structs() ->
    {'Elixir.Patina.ReprPatinaDefault.AtomUnit',
     'Elixir.Patina.ReprPatinaDefault.AtomBraced',
     'Elixir.Patina.ReprPatinaDefault.AtomTuple'}.

default_atoms() ->
    {'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Unit',
     'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Braced',
     'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Tuple'}.

explicit_atoms() ->
    {'Elixir.Patina.ReprPatinaDefault.ExplicitAtom.Unit',
     'Elixir.Patina.ReprPatinaDefault.ExplicitAtom.Braced',
     'Elixir.Patina.ReprPatinaDefault.ExplicitAtom.Tuple'}.

atom_patterns() ->
    'Elixir.Patina.ReprPatinaDefault.AtomUnit' =
        'Elixir.Patina.ReprPatinaDefault.AtomUnit',
    'Elixir.Patina.ReprPatinaDefault.AtomBraced' =
        'Elixir.Patina.ReprPatinaDefault.AtomBraced',
    'Elixir.Patina.ReprPatinaDefault.AtomTuple' =
        'Elixir.Patina.ReprPatinaDefault.AtomTuple',
    _element@0_0 = case
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Unit'
                       of
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Unit' ->
                           true;
                       _ -> false
                   end,
    _element@1_0 = case
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Braced'
                       of
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Braced' ->
                           true;
                       _ -> false
                   end,
    _element@2_0 = case
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Tuple'
                       of
                       'Elixir.Patina.ReprPatinaDefault.DefaultAtom.Tuple' ->
                           true;
                       _ -> false
                   end,
    {_element@0_0, _element@1_0, _element@2_0}.

greedy_first(_value@0_0) -> _value@0_0.

greedy_second(_value@0_0) ->
    {'Elixir.Patina.ReprPatinaDefault.Greedy.Second',
     _value@0_0}.

greedy_text(_value@0_0) -> _value@0_0.

greedy_nil() ->
    'Elixir.Patina.ReprPatinaDefault.Greedy.Nil'.

source_order() ->
    _element@0_0 = x,
    _element@1_0 = true,
    {_element@0_0,
     {'Elixir.Patina.ReprPatinaDefault.WideFirst.Flag',
      true},
     _element@1_0,
     {'Elixir.Patina.ReprPatinaDefault.NarrowFirst.Name',
      x}}.

open(_value@0_0) ->
    _element@1_0 =
        {'Elixir.Patina.ReprPatinaDefault.Open.Open',
         _value@0_0},
    _element@2_0 = <<"text"/utf8>>,
    {_element@1_0,
     _element@2_0,
     'Elixir.Patina.ReprPatinaDefault.Open.Nil',
     {'Elixir.Patina.ReprPatinaDefault.Open.Pair', 1, 2}}.

classify_open(_value@0_0) ->
    case _value@0_0 of
        {'Elixir.Patina.ReprPatinaDefault.Open.Open', _} ->
            open;
        _value@1_0 = _ when erlang:is_binary(_value@1_0) ->
            text;
        'Elixir.Patina.ReprPatinaDefault.Open.Nil' -> nil;
        {'Elixir.Patina.ReprPatinaDefault.Open.Pair', _, _} ->
            pair
    end.

later_inferred(_value@0_0) ->
    {'Elixir.Patina.ReprPatinaDefault.LaterExplicit.Inferred',
     _value@0_0}.

later_explicit(_value@0_0) -> _value@0_0.

cascade() ->
    _element@0_0 = 1,
    _element@1_0 = <<"text"/utf8>>,
    {_element@0_0,
     {number, 2},
     {tuple, {pair, 3}},
     _element@1_0}.

classify_cascade(_value@0_0) ->
    case _value@0_0 of
        _value@1_0 = _ when erlang:is_integer(_value@1_0) ->
            pair;
        {number, _} -> number;
        {tuple, _} -> tuple;
        _value@2_0 = _ when erlang:is_binary(_value@2_0) -> text
    end.

wrapped(_value@0_0) ->
    _element@2_0 = case _value@0_0 of
                       _value@1_0
                           when (erlang:is_tuple(_value@1_0) andalso
                                     erlang:tuple_size(_value@1_0) =:= 2)
                                    andalso
                                    erlang:element(1, _value@1_0) =:= some ->
                           {some, _value@1_0};
                       _value@1_0 when _value@1_0 =:= none ->
                           {some, _value@1_0};
                       _value@1_0 -> _value@1_0
                   end,
    {_element@2_0, none}.

unit() -> 'Elixir.Patina.ReprPatinaDefault.Unit'.

newtype(_value@0_0) -> _value@0_0.

record(_value@0_0, _label@1_0) ->
    {'Elixir.Patina.ReprPatinaDefault.Record',
     _value@0_0,
     _label@1_0}.

record_value(_record@0_0) ->
    erlang:element(2, _record@0_0).
