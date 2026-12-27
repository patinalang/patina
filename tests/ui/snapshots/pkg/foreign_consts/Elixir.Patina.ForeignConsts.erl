-file("tests/ui/src/pkg/foreign_consts.pt", 1).

-module('Elixir.Patina.ForeignConsts').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         computed_unit_x/0,
         'consts::HasValue::$patina_const::VALUE<foreign_consts::Three>'/1,
         'consts::HasValue::$patina_witness<foreign_consts::Three>'/0,
         foreign_doubled_of_local_impl/0,
         generic_empty/0,
         header/0,
         is_header/1,
         is_pair/1,
         local_pairs/0,
         origin_y/0,
         pair/0]).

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

computed_unit_x() ->
    _const_COMPUTED_UNIT@1_0 = begin
                                   _x@0_0 = 2 - 1,
                                   {'Elixir.Patina.Consts.Point', _x@0_0, 1}
                               end,
    erlang:element(2, _const_COMPUTED_UNIT@1_0).

'consts::HasValue::$patina_const::VALUE<foreign_consts::Three>'(_witness_HasValue@0_0) ->
    3.

'consts::HasValue::$patina_witness<foreign_consts::Three>'() ->
    {{fun 'Elixir.Patina.ForeignConsts':'consts::HasValue::$patina_const::VALUE<foreign_consts::Three>'/1},
     {},
     {}}.

foreign_doubled_of_local_impl() ->
    _witness_HasValue@0_0 =
        'consts::HasValue::$patina_witness<foreign_consts::Three>'(),
    _const_HasValue_VALUE@1_0 =
        'consts::HasValue::$patina_const::VALUE<foreign_consts::Three>'(_witness_HasValue@0_0),
    _const_DOUBLED@2_0 = _const_HasValue_VALUE@1_0 * 2,
    _const_DOUBLED@2_0.

generic_empty() -> [].

header() -> <<80, 84, 2:16/integer>>.

is_header(_value@0_0) ->
    _const_HEADER@1_0 = <<80, 84, 2:16/integer>>,
    case _value@0_0 of
        _const_HEADER@1_0 -> true;
        _ -> false
    end.

is_pair(_value@0_0) ->
    _const_PAIR@1_0 = {[1, 2, 3],
                       #{<<"answer"/utf8>> => 42}},
    case _value@0_0 of
        _const_PAIR@1_0 -> true;
        _ -> false
    end.

local_pairs() ->
    [{[1, 2, 3], #{<<"answer"/utf8>> => 42}},
     {[1, 2, 3], #{<<"answer"/utf8>> => 42}}].

origin_y() ->
    erlang:element(3, {'Elixir.Patina.Consts.Point', 0, 0}).

pair() -> {[1, 2, 3], #{<<"answer"/utf8>> => 42}}.
