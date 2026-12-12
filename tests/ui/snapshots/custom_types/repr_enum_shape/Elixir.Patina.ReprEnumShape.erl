-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      1).

-module('Elixir.Patina.ReprEnumShape').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         mostly_tagged/0,
         all_records/0,
         tagged_units/0,
         records/0,
         record_fallback/0,
         record_fallback_value/1,
         tagged_fallback/0,
         always_tagged/0,
         styled/0]).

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

mostly_tagged() -> {unit, {value, 1}, {pair, 2, 3}}.

all_records() ->
    _element@0_0 =
        'Elixir.Patina.ReprEnumShape.AllRecords':'$patina_constructor__Unit'(),
    _element@1_0 =
        'Elixir.Patina.ReprEnumShape.AllRecords':'$patina_constructor__Value'(1),
    {_element@0_0, _element@1_0}.

tagged_units() -> {{first}, {second}}.

records() ->
    _element@0_0 =
        'Elixir.Patina.ReprEnumShape.Records':'$patina_constructor__Value'(1),
    _element@1_0 =
        'Elixir.Patina.ReprEnumShape.Records':'$patina_constructor__Pair'(2,
                                                                          3),
    {_element@0_0, _element@1_0}.

record_fallback() ->
    _element@0_0 = 1,
    _element@1_0 =
        'Elixir.Patina.ReprEnumShape.RecordFallback':'$patina_constructor__Second'(2),
    _element@2_0 = <<"text"/utf8>>,
    {_element@0_0, _element@1_0, _element@2_0}.

record_fallback_value(_value@0_0) ->
    case [] of
        {'$patina_label_0', _n@4_0} -> _n@4_0;
        _ ->
            case _value@0_0 of
                _value@2_0 = _n@1_0
                    when erlang:is_integer(_value@2_0) ->
                    '$patina_marker':jump('$patina_label_0', _n@1_0),
                    [];
                #'Elixir.Patina.ReprEnumShape.RecordFallback':'Second'{'0'
                                                                           =
                                                                           _n@1_0} ->
                    '$patina_marker':jump('$patina_label_0', _n@1_0),
                    [];
                _value@3_0 = _ when erlang:is_binary(_value@3_0) -> -1
            end
    end.

tagged_fallback() ->
    _element@0_0 = 1,
    {_element@0_0, {second, 2}}.

always_tagged() -> {value, 1}.

styled() -> {first_thing, second_thing}.
