-file("tests/ui/src/generics/witness/forward.pt", 5).

-module('Elixir.Patina.Forward.S').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'forward::Tr::method<forward::S>'/2,
         'forward::Tr::$patina_witness<forward::S>'/0]).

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

'forward::Tr::method<forward::S>'(_witness_Tr@0_0,
                                  _self@1_0) ->
    io:put_chars(begin
                     _element@3_0 = begin
                                        _element@2_0 = io_lib:format("~ktp",
                                                                     [_self@1_0]),
                                        [<<"Tr::method("/utf8>>,
                                         _element@2_0,
                                         <<")"/utf8>>]
                                    end,
                     [_element@3_0]
                 end),
    io:nl(),
    {}.

'forward::Tr::$patina_witness<forward::S>'() ->
    {{fun 'Elixir.Patina.Forward.S':'forward::Tr::method<forward::S>'/2},
     {},
     {}}.
