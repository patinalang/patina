-file("tests/ui/src/generics/witness/nested_assoc_bo"
      "und.pt",
      20).

-module('Elixir.Patina.NestedAssocBound.Tag').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'nested_assoc_bound::Label::label<nested_assoc_bound::Tag>'/2,
         'nested_assoc_bound::Label::$patina_witness<nested_assoc_bound::Tag>'/0]).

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

'nested_assoc_bound::Label::label<nested_assoc_bound::Tag>'(_witness_Label@0_0,
                                                            _self@1_0) ->
    <<"tag"/utf8>>.

'nested_assoc_bound::Label::$patina_witness<nested_assoc_bound::Tag>'() ->
    {{fun 'Elixir.Patina.NestedAssocBound.Tag':'nested_assoc_bound::Label::label<nested_assoc_bound::Tag>'/2},
     {},
     {}}.
