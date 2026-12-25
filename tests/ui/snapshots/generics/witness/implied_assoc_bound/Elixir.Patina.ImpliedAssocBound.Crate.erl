-file("tests/ui/src/generics/witness/implied_assoc_b"
      "ound.pt",
      23).

-module('Elixir.Patina.ImpliedAssocBound.Crate').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'implied_assoc_bound::HasItem::$patina_type::Item<implied_assoc_bound::Crate>'/1,
         'implied_assoc_bound::HasItem::item<implied_assoc_bound::Crate>'/2,
         'implied_assoc_bound::HasItem::$patina_witness<implied_assoc_bound::Crate>'/0,
         'implied_assoc_bound::LabelledWithItems::other<implied_assoc_bound::Crate>'/2,
         'implied_assoc_bound::LabelledWithItems::$patina_witness<implied_assoc_bound::Crate>'/0]).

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

'implied_assoc_bound::HasItem::$patina_type::Item<implied_assoc_bound::Crate>'(_witness_HasItem@0_0) ->
    {}.

'implied_assoc_bound::HasItem::item<implied_assoc_bound::Crate>'(_witness_HasItem@0_0,
                                                                 _self@1_0) ->
    'Elixir.Patina.ImpliedAssocBound.Tag'.

'implied_assoc_bound::HasItem::$patina_witness<implied_assoc_bound::Crate>'() ->
    {{fun 'Elixir.Patina.ImpliedAssocBound.Crate':'implied_assoc_bound::HasItem::$patina_type::Item<implied_assoc_bound::Crate>'/1,
      fun 'Elixir.Patina.ImpliedAssocBound.Crate':'implied_assoc_bound::HasItem::item<implied_assoc_bound::Crate>'/2},
     {},
     {}}.

'implied_assoc_bound::LabelledWithItems::other<implied_assoc_bound::Crate>'(_witness_LabelledWithItems@0_0,
                                                                            _self@1_0) ->
    1.

'implied_assoc_bound::LabelledWithItems::$patina_witness<implied_assoc_bound::Crate>'() ->
    _witness_HasItem@0_0 =
        {{fun 'Elixir.Patina.ImpliedAssocBound.Crate':'implied_assoc_bound::HasItem::$patina_type::Item<implied_assoc_bound::Crate>'/1,
          fun 'Elixir.Patina.ImpliedAssocBound.Crate':'implied_assoc_bound::HasItem::item<implied_assoc_bound::Crate>'/2},
         {},
         {}},
    _witness_Label@1_0 =
        {{fun 'Elixir.Patina.ImpliedAssocBound.Tag':'implied_assoc_bound::Label::label<implied_assoc_bound::Tag>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.ImpliedAssocBound.Crate':'implied_assoc_bound::LabelledWithItems::other<implied_assoc_bound::Crate>'/2},
     {_witness_HasItem@0_0, _witness_Label@1_0},
     {}}.
