-file("tests/ui/src/flow_control/for_str_match_conte"
      "xt.pt",
      10).

-module('Elixir.Patina.ForStrMatchContext.Chars').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'/1,
         'core::iter::Iterator::next<for_str_match_context::Chars>'/2,
         'core::iter::Iterator::$patina_witness<for_str_match_context::Chars>'/0]).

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

'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'(_witness_Iterator@0_0) ->
    {}.

'core::iter::Iterator::next<for_str_match_context::Chars>'(_witness_Iterator@0_0,
                                                           _self@1_0) ->
    case _self@1_0 of
        <<_c@2_0/utf8, _rest@3_0/binary>> ->
            _0@5_0 = begin
                         _element@4_0 = _rest@3_0, {_c@2_0, _element@4_0}
                     end,
            _0@5_0;
        _ -> nil
    end.

'core::iter::Iterator::$patina_witness<for_str_match_context::Chars>'() ->
    {{fun 'Elixir.Patina.ForStrMatchContext.Chars':'core::iter::Iterator::$patina_type::Item<for_str_match_context::Chars>'/1,
      fun 'Elixir.Patina.ForStrMatchContext.Chars':'core::iter::Iterator::next<for_str_match_context::Chars>'/2,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::count'/2,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::map'/3,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::intersperse'/3,
      fun 'Elixir.Patina.Core.Iter':'core::iter::Iterator::collect'/3},
     {},
     {}}.
