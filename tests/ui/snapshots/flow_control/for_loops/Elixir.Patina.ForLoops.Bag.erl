-file("tests/ui/src/flow_control/for_loops.pt", 163).

-module('Elixir.Patina.ForLoops.Bag').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::iter::IntoIterator::$patina_type::Item<for_loops::Bag>'/1,
         'core::iter::IntoIterator::$patina_type::IntoIter<for_loops::Bag>'/1,
         'core::iter::IntoIterator::into_iter<for_loops::Bag>'/2,
         'core::iter::IntoIterator::$patina_witness<for_loops::Bag>'/0]).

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

'core::iter::IntoIterator::$patina_type::Item<for_loops::Bag>'(_witness_IntoIterator@0_0) ->
    {}.

'core::iter::IntoIterator::$patina_type::IntoIter<for_loops::Bag>'(_witness_IntoIterator@0_0) ->
    _witness_Iterator@1_0 =
        {{fun 'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::$patina_type::Item<core::list::Elements<_>>'/1,
          fun 'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::next<core::list::Elements<_>>'/2,
          fun 'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::count<core::list::Elements<_>>'/2,
          fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::map'/3,
          fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::intersperse'/3,
          fun 'Elixir.Patina.Core.List.Elements':'core::iter::Iterator::collect<core::list::Elements<_>>'/3},
         {},
         {}},
    {_witness_Iterator@1_0}.

'core::iter::IntoIterator::into_iter<for_loops::Bag>'(_witness_IntoIterator@0_0,
                                                      _self@1_0) ->
    _self@2_0 = _self@1_0,
    _self@2_0.

'core::iter::IntoIterator::$patina_witness<for_loops::Bag>'() ->
    {{fun 'Elixir.Patina.ForLoops.Bag':'core::iter::IntoIterator::$patina_type::Item<for_loops::Bag>'/1,
      fun 'Elixir.Patina.ForLoops.Bag':'core::iter::IntoIterator::$patina_type::IntoIter<for_loops::Bag>'/1,
      fun 'Elixir.Patina.ForLoops.Bag':'core::iter::IntoIterator::into_iter<for_loops::Bag>'/2},
     {},
     {}}.
