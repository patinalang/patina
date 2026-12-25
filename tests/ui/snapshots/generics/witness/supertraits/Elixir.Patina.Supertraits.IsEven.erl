-file("tests/ui/src/generics/witness/supertraits.pt",
      76).

-module('Elixir.Patina.Supertraits.IsEven').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'supertraits::Pred::test<supertraits::IsEven>'/3,
         'supertraits::Pred::$patina_witness<supertraits::IsEven>'/0]).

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

'supertraits::Pred::test<supertraits::IsEven>'(_witness_Pred@0_0,
                                               _self@1_0, _n@2_0) ->
    _n@2_0 rem 2 =:= 0.

'supertraits::Pred::$patina_witness<supertraits::IsEven>'() ->
    {{fun 'Elixir.Patina.Supertraits.IsEven':'supertraits::Pred::test<supertraits::IsEven>'/3},
     {},
     {}}.
