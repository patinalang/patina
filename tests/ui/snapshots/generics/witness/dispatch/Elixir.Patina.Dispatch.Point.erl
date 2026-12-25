-file("tests/ui/src/generics/witness/dispatch.pt", 1).

-module('Elixir.Patina.Dispatch.Point').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'dispatch::Area::area<dispatch::Point>'/2,
         'dispatch::Area::$patina_witness<dispatch::Point>'/0]).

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

'dispatch::Area::area<dispatch::Point>'(_witness_Area@0_0,
                                        _self@1_0) ->
    io:put_chars(begin
                     _element@3_0 = begin
                                        _element@2_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Area::area("/utf8>>,
                                         _element@2_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@3_0]
                 end),
    io:nl(),
    erlang:element(2, _self@1_0) *
        erlang:element(3, _self@1_0).

'dispatch::Area::$patina_witness<dispatch::Point>'() ->
    {{fun 'Elixir.Patina.Dispatch.Point':'dispatch::Area::area<dispatch::Point>'/2},
     {},
     {}}.
