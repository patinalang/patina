-file("tests/ui/src/trait/native_eq.pt", 19).

-module('Elixir.Patina.NativeEq.HandWrittenNativeEq').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::PartialEq::eq<native_eq::HandWrittenNativeEq>'/3,
         'core::PartialEq::$patina_witness<native_eq::HandWrittenNativeEq>'/0]).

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

'core::PartialEq::eq<native_eq::HandWrittenNativeEq>'(_witness_PartialEq@0_0,
                                                      _self@1_0, _other@2_0) ->
    _self@1_0 =:= _other@2_0.

'core::PartialEq::$patina_witness<native_eq::HandWrittenNativeEq>'() ->
    {{fun 'Elixir.Patina.NativeEq.HandWrittenNativeEq':'core::PartialEq::eq<native_eq::HandWrittenNativeEq>'/3,
      fun 'Elixir.Patina.Core':'core::PartialEq::ne'/3},
     {},
     {}}.
