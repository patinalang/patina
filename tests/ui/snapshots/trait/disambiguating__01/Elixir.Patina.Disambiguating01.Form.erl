-file("tests/ui/src/trait/disambiguating__01.pt", 15).

-module('Elixir.Patina.Disambiguating01.Form').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'disambiguating__01::UsernameWidget::get<disambiguating__01::Form>'/2,
         'disambiguating__01::UsernameWidget::$patina_witness<disambiguating__01::Form>'/0,
         'disambiguating__01::AgeWidget::get<disambiguating__01::Form>'/2,
         'disambiguating__01::AgeWidget::$patina_witness<disambiguating__01::Form>'/0]).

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

'disambiguating__01::UsernameWidget::get<disambiguating__01::Form>'(_witness_UsernameWidget@0_0,
                                                                    _self@1_0) ->
    erlang:element(2, _self@1_0).

'disambiguating__01::UsernameWidget::$patina_witness<disambiguating__01::Form>'() ->
    {{fun 'Elixir.Patina.Disambiguating01.Form':'disambiguating__01::UsernameWidget::get<disambiguating__01::Form>'/2},
     {},
     {}}.

'disambiguating__01::AgeWidget::get<disambiguating__01::Form>'(_witness_AgeWidget@0_0,
                                                               _self@1_0) ->
    erlang:element(3, _self@1_0).

'disambiguating__01::AgeWidget::$patina_witness<disambiguating__01::Form>'() ->
    {{fun 'Elixir.Patina.Disambiguating01.Form':'disambiguating__01::AgeWidget::get<disambiguating__01::Form>'/2},
     {},
     {}}.
