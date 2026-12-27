-file("tests/ui/src/generics/witness/unbounded_slot.pt",
      1).

-module('Elixir.Patina.UnboundedSlot').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         main/0,
         'unbounded_slot::Tr::$patina_witness<unbounded_slot::Holder<_>>'/0,
         'unbounded_slot::Tr::method<unbounded_slot::Holder<_>>'/2]).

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

call(_h@0_0) ->
    _witness_Tr@1_0 =
        'unbounded_slot::Tr::$patina_witness<unbounded_slot::Holder<_>>'(),
    'unbounded_slot::Tr::method<unbounded_slot::Holder<_>>'(_witness_Tr@1_0,
                                                            _h@0_0).

main() ->
    _h@0_0 = 1,
    call(_h@0_0).

'unbounded_slot::Tr::$patina_witness<unbounded_slot::Holder<_>>'() ->
    {{fun 'Elixir.Patina.UnboundedSlot':'unbounded_slot::Tr::method<unbounded_slot::Holder<_>>'/2},
     {},
     {}}.

'unbounded_slot::Tr::method<unbounded_slot::Holder<_>>'(_witness_Tr@0_0,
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
