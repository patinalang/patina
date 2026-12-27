-file("tests/ui/src/implicit_export.pt", 1).

-module('Elixir.Patina.ImplicitExport').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'implicit_export::FooTrait::$patina_witness<implicit_export::Foo>'/0,
         'implicit_export::FooTrait::bar'/1,
         'implicit_export::FooTrait::bar<implicit_export::Foo>'/1,
         main/0]).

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

'implicit_export::FooTrait::$patina_witness<implicit_export::Foo>'() ->
    {{fun 'Elixir.Patina.ImplicitExport':'implicit_export::FooTrait::bar<implicit_export::Foo>'/1},
     {},
     {}}.

'implicit_export::FooTrait::bar'(_witness_FooTrait@0_0) ->
    {}.

'implicit_export::FooTrait::bar<implicit_export::Foo>'(_witness_FooTrait@0_0) ->
    'Elixir.Patina.ImplicitExport.Foo':priv_foo().

main() -> 'Elixir.Patina.ImplicitExport.Bar':bar().
