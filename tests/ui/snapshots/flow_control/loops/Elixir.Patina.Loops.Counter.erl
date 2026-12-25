-file("tests/ui/src/flow_control/loops.pt", 259).

-module('Elixir.Patina.Loops.Counter').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'loops::Count::count<loops::Counter<int>>'/3,
         'loops::Count::$patina_witness<loops::Counter<int>>'/0,
         'loops::Count::count<loops::Counter<str>>'/3,
         'loops::Count::$patina_witness<loops::Counter<str>>'/0]).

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

'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_0,
                                                         _limit@2_0) ->
    case [] of
        {'$patina_label_0', _n@3_2} -> _n@3_2;
        _ ->
            case _n@3_0 < _limit@2_0 of
                true ->
                    _n@3_1 = _n@3_0 + 1,
                    {};
                _ ->
                    _branch_value@4_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _n@3_0),
                                            []
                                        end,
                    _n@3_1 = _n@3_0,
                    _branch_value@4_0
            end,
            'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_1,
                                                                     _limit@2_0)
    end.

'loops::Count::count<loops::Counter<int>>'(_witness_Count@0_0,
                                           _self@1_0, _limit@2_0) ->
    _n@3_0 = 0,
    _n@3_1 =
        'loops::Count::count<loops::Counter<int>>$patina_loop_0'(_n@3_0,
                                                                 _limit@2_0),
    _n@3_1.

'loops::Count::$patina_witness<loops::Counter<int>>'() ->
    {{fun 'Elixir.Patina.Loops.Counter':'loops::Count::count<loops::Counter<int>>'/3},
     {},
     {}}.

'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_0,
                                                         _limit@2_0) ->
    case [] of
        {'$patina_label_0', _n@3_2} -> _n@3_2;
        _ ->
            case _n@3_0 < _limit@2_0 of
                true ->
                    _n@3_1 = _n@3_0 + 2,
                    {};
                _ ->
                    _branch_value@4_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  _n@3_0),
                                            []
                                        end,
                    _n@3_1 = _n@3_0,
                    _branch_value@4_0
            end,
            'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_1,
                                                                     _limit@2_0)
    end.

'loops::Count::count<loops::Counter<str>>'(_witness_Count@0_0,
                                           _self@1_0, _limit@2_0) ->
    _n@3_0 = 0,
    _n@3_1 =
        'loops::Count::count<loops::Counter<str>>$patina_loop_0'(_n@3_0,
                                                                 _limit@2_0),
    _n@3_1.

'loops::Count::$patina_witness<loops::Counter<str>>'() ->
    {{fun 'Elixir.Patina.Loops.Counter':'loops::Count::count<loops::Counter<str>>'/3},
     {},
     {}}.
