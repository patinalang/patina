-file("tests/ui/src/generics/witness/supertraits.pt",
      77).

-module('Elixir.Patina.Supertraits.Books').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'supertraits::Shelf::size<supertraits::Books>'/2,
         'supertraits::Shelf::$patina_witness<supertraits::Books>'/0,
         'supertraits::Library::$patina_witness<supertraits::Books>'/0]).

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

'supertraits::Shelf::size<supertraits::Books>'(_witness_Shelf@0_0,
                                               _self@1_0) ->
    _self@1_0.

'supertraits::Shelf::$patina_witness<supertraits::Books>'() ->
    {{fun 'Elixir.Patina.Supertraits.Books':'supertraits::Shelf::size<supertraits::Books>'/2},
     {},
     {}}.

'supertraits::Library::$patina_witness<supertraits::Books>'() ->
    _witness_Shelf@0_0 =
        {{fun 'Elixir.Patina.Supertraits.Books':'supertraits::Shelf::size<supertraits::Books>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.Supertraits':'supertraits::Library::count'/4},
     {_witness_Shelf@0_0},
     {}}.
