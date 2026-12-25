-file("tests/ui/src/trait/blanket_impl.pt", 43).

-module('Elixir.Patina.BlanketImpl.Nested').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'blanket_impl::nested::Twice::twice<_>'/2,
         'blanket_impl::nested::Twice::$patina_witness<_>'/1]).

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

'blanket_impl::nested::Twice::twice<_>'(_witness_Twice@0_0,
                                        _self@1_0) ->
    _where_Twice@2_0 = erlang:element(3,
                                      _witness_Twice@0_0),
    _witness_Describe@3_0 = erlang:element(1,
                                           _where_Twice@2_0),
    _vtable_Describe@4_0 = erlang:element(1,
                                          _witness_Describe@3_0),
    _fn_Describe_describe@5_0 = erlang:element(1,
                                               _vtable_Describe@4_0),
    <<(_fn_Describe_describe@5_0(_witness_Describe@3_0,
                                 _self@1_0))/binary,
      (_fn_Describe_describe@5_0(_witness_Describe@3_0,
                                 _self@1_0))/binary>>.

'blanket_impl::nested::Twice::$patina_witness<_>'(_witnesses_where_Twice@0_0) ->
    {{fun 'Elixir.Patina.BlanketImpl.Nested':'blanket_impl::nested::Twice::twice<_>'/2},
     {},
     _witnesses_where_Twice@0_0}.
