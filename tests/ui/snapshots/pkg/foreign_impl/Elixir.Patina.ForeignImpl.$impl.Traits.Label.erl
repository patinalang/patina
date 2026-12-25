-file("tests/ui/src/pkg/foreign_impl.pt", 11).

-module('Elixir.Patina.ForeignImpl.$impl.Traits.Label').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'foreign_impl::Size::size<traits::Label>'/2,
         'foreign_impl::Size::$patina_witness<traits::Label>'/0]).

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

'foreign_impl::Size::size<traits::Label>'(_witness_Size@0_0,
                                          _self@1_0) ->
    5.

'foreign_impl::Size::$patina_witness<traits::Label>'() ->
    {{fun 'Elixir.Patina.ForeignImpl.$impl.Traits.Label':'foreign_impl::Size::size<traits::Label>'/2},
     {},
     {}}.
