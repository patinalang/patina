-file("tests/ui/src/trait/defaults.pt", 1).

-module('Elixir.Patina.Defaults').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'defaults::Animal::calls_required'/2,
         'defaults::Animal::calls_default'/2,
         'defaults::Animal::with_bounded_param'/4,
         'defaults::Animal::returns_self'/2,
         'defaults::Animal::whisper'/2,
         sheep_calls_required/1,
         dog_calls_required/1,
         sheep_with_bounded_param/1,
         dog_with_bounded_param/1,
         sheep_calls_defaults/1,
         sheep_via/1,
         dog_via/1,
         sheep_returns_self/1,
         dog_returns_self/1,
         'defaults::Combine::uses_rhs_witness'/4,
         combine_coin_piles/2,
         combine_coin_with_note/2,
         combine_note_piles_via/2,
         combine_coin_with_note_via/2,
         double/1,
         'defaults::Greeter::greet'/2,
         greet/1,
         greet_through_witness/1,
         'defaults::Container::needs_item_witness'/3,
         describe_boxed/1,
         describe_wrapped/1,
         describe_rewrapped/1,
         describe_loose/1,
         describe_first_loose/1,
         describe_nested/1,
         'defaults::Maker::make'/2,
         make/0,
         'defaults::Numbered::$patina_const::D'/1,
         'defaults::Numbered::consts'/2,
         one_consts/0,
         two_consts/0,
         plus_one_consts/0,
         sum_two/0,
         one_c/0,
         plus_two_d/0,
         doubled_k/0,
         int_ne/2,
         str_ne/2,
         p_ne/2,
         p_differ/2,
         int_differ/2,
         ring_loud/0,
         ring_quiet/0,
         ring_quiet_directly/0,
         describe_through_pointer/1,
         ne_through_pointer/2,
         sheep_calls_required_through_pointer/1,
         'defaults::Tag::tag<defaults::Bell>'/2,
         'defaults::Tag::$patina_witness<defaults::Bell>'/0,
         'defaults::Animal::name<defaults::Sheep>'/2,
         'defaults::Animal::noise<defaults::Sheep>'/2,
         'defaults::Animal::$patina_witness<defaults::Sheep>'/0,
         'defaults::Animal::name<defaults::Dog>'/2,
         'defaults::Animal::noise<defaults::Dog>'/2,
         'defaults::Animal::calls_required<defaults::Dog>'/2,
         'defaults::Animal::$patina_witness<defaults::Dog>'/0,
         'defaults::Value::value<defaults::Coin>'/2,
         'defaults::Value::$patina_witness<defaults::Coin>'/0,
         'defaults::Value::value<defaults::Note>'/2,
         'defaults::Value::$patina_witness<defaults::Note>'/0,
         'defaults::Value::value<defaults::Pile<_>>'/2,
         'defaults::Value::$patina_witness<defaults::Pile<_>>'/1,
         'defaults::Combine::$patina_witness<defaults::Pile<_>>'/1,
         'defaults::Combine<defaults::Note>::$patina_witness<defaults::Coin>'/0,
         'defaults::inner::Doubler::base<defaults::N>'/2,
         'defaults::inner::Doubler::$patina_witness<defaults::N>'/0,
         'defaults::Named::name<defaults::Person>'/2,
         'defaults::Named::$patina_witness<defaults::Person>'/0,
         'defaults::Greeter::$patina_witness<defaults::Person>'/0,
         'defaults::Describe::describe<defaults::Name>'/2,
         'defaults::Describe::$patina_witness<defaults::Name>'/0,
         'defaults::Container::$patina_type::Item<defaults::Boxed>'/1,
         'defaults::Container::get<defaults::Boxed>'/2,
         'defaults::Container::$patina_witness<defaults::Boxed>'/0,
         'defaults::Describe::describe<defaults::Boxed>'/2,
         'defaults::Describe::$patina_witness<defaults::Boxed>'/0,
         'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'/1,
         'defaults::Container::get<defaults::Wrapped<_>>'/2,
         'defaults::Container::$patina_witness<defaults::Wrapped<_>>'/1,
         'defaults::Container::$patina_type::Item<defaults::Rewrapped>'/1,
         'defaults::Container::get<defaults::Rewrapped>'/2,
         'defaults::Container::$patina_witness<defaults::Rewrapped>'/0,
         'defaults::Container::$patina_type::Item<defaults::Loose<_>>'/1,
         'defaults::Container::get<defaults::Loose<_>>'/2,
         'defaults::Container::$patina_witness<defaults::Loose<_>>'/0,
         'defaults::Maker::$patina_witness<defaults::Boxed>'/0,
         'defaults::Numbered::$patina_const::C<defaults::One>'/1,
         'defaults::Numbered::$patina_witness<defaults::One>'/0,
         'defaults::Numbered::$patina_const::C<defaults::Two>'/1,
         'defaults::Numbered::$patina_const::D<defaults::Two>'/1,
         'defaults::Numbered::$patina_witness<defaults::Two>'/0,
         'defaults::Numbered::$patina_const::C<defaults::Plus<_>>'/1,
         'defaults::Numbered::$patina_witness<defaults::Plus<_>>'/1,
         'defaults::Konst::$patina_const::K<defaults::Holder>'/1,
         'defaults::Konst::$patina_witness<defaults::Holder>'/0,
         'core::PartialEq::eq<defaults::P>'/3,
         'core::PartialEq::$patina_witness<defaults::P>'/0,
         'defaults::Ring::ring<defaults::Loud>'/4,
         'defaults::Ring::$patina_witness<defaults::Loud>'/0,
         'defaults::Ring::ring<defaults::Quiet>'/4,
         'defaults::Ring::$patina_witness<defaults::Quiet>'/0]).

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

'defaults::Animal::calls_required'(_witness_Animal@0_0,
                                   _self@1_0) ->
    _vtable_Animal@2_0 = erlang:element(1,
                                        _witness_Animal@0_0),
    _fn_Animal_noise@3_0 = erlang:element(2,
                                          _vtable_Animal@2_0),
    _fn_Animal_name@4_0 = erlang:element(1,
                                         _vtable_Animal@2_0),
    _element@5_0 = _fn_Animal_name@4_0(_witness_Animal@0_0,
                                       _self@1_0),
    _element@6_0 = _fn_Animal_noise@3_0(_witness_Animal@0_0,
                                        _self@1_0),
    {_element@5_0, _element@6_0}.

'defaults::Animal::calls_default'(_witness_Animal@0_0,
                                  _self@1_0) ->
    _vtable_Animal@2_0 = erlang:element(1,
                                        _witness_Animal@0_0),
    _fn_Animal_calls_required@3_0 = erlang:element(3,
                                                   _vtable_Animal@2_0),
    _element@4_0 =
        _fn_Animal_calls_required@3_0(_witness_Animal@0_0,
                                      _self@1_0),
    _element@5_0 =
        _fn_Animal_calls_required@3_0(_witness_Animal@0_0,
                                      _self@1_0),
    {_element@4_0, _element@5_0}.

'defaults::Animal::with_bounded_param'(_witness_Animal@0_0,
                                       _witnesses_where_Animal_with_bounded_param@1_0,
                                       _self@2_0, _tag@3_0) ->
    _vtable_Animal@4_0 = erlang:element(1,
                                        _witness_Animal@0_0),
    _fn_Animal_noise@5_0 = erlang:element(2,
                                          _vtable_Animal@4_0),
    _fn_Animal_name@6_0 = erlang:element(1,
                                         _vtable_Animal@4_0),
    _witness_Tag@7_0 = erlang:element(1,
                                      _witnesses_where_Animal_with_bounded_param@1_0),
    _vtable_Tag@8_0 = erlang:element(1, _witness_Tag@7_0),
    _fn_Tag_tag@9_0 = erlang:element(1, _vtable_Tag@8_0),
    _element@10_0 = _fn_Animal_name@6_0(_witness_Animal@0_0,
                                        _self@2_0),
    _element@11_0 =
        _fn_Animal_noise@5_0(_witness_Animal@0_0, _self@2_0),
    _element@12_0 = _fn_Tag_tag@9_0(_witness_Tag@7_0,
                                    _tag@3_0),
    {_element@10_0, _element@11_0, _element@12_0}.

'defaults::Animal::returns_self'(_witness_Animal@0_0,
                                 _self@1_0) ->
    _this@2_0 = _self@1_0,
    _this@2_0.

'defaults::Animal::whisper'(_witness_Animal@0_0,
                            _self@1_0) ->
    _vtable_Animal@2_0 = erlang:element(1,
                                        _witness_Animal@0_0),
    _fn_Animal_name@3_0 = erlang:element(1,
                                         _vtable_Animal@2_0),
    _fn_Animal_name@3_0(_witness_Animal@0_0, _self@1_0).

via(_witnesses_where_via@0_0, _animal@1_0) ->
    _witness_Animal@2_0 = erlang:element(1,
                                         _witnesses_where_via@0_0),
    _vtable_Animal@3_0 = erlang:element(1,
                                        _witness_Animal@2_0),
    _fn_Animal_calls_default@4_0 = erlang:element(4,
                                                  _vtable_Animal@3_0),
    _fn_Animal_calls_required@5_0 = erlang:element(3,
                                                   _vtable_Animal@3_0),
    _element@6_0 =
        _fn_Animal_calls_required@5_0(_witness_Animal@2_0,
                                      _animal@1_0),
    _element@7_0 =
        _fn_Animal_calls_default@4_0(_witness_Animal@2_0,
                                     _animal@1_0),
    {_element@6_0, _element@7_0}.

sheep_calls_required(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    'defaults::Animal::calls_required'(_witness_Animal@1_0,
                                       _name@0_0).

dog_calls_required(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Dog>'(),
    'defaults::Animal::calls_required<defaults::Dog>'(_witness_Animal@1_0,
                                                      _name@0_0).

sheep_with_bounded_param(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    _witness_Tag@2_0 =
        'defaults::Tag::$patina_witness<defaults::Bell>'(),
    _witnesses_where_Animal_with_bounded_param@3_0 =
        {_witness_Tag@2_0},
    'defaults::Animal::with_bounded_param'(_witness_Animal@1_0,
                                           _witnesses_where_Animal_with_bounded_param@3_0,
                                           _name@0_0,
                                           'Elixir.Patina.Defaults.Bell').

dog_with_bounded_param(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Dog>'(),
    _witness_Tag@2_0 =
        'defaults::Tag::$patina_witness<defaults::Bell>'(),
    _witnesses_where_Animal_with_bounded_param@3_0 =
        {_witness_Tag@2_0},
    'defaults::Animal::with_bounded_param'(_witness_Animal@1_0,
                                           _witnesses_where_Animal_with_bounded_param@3_0,
                                           _name@0_0,
                                           'Elixir.Patina.Defaults.Bell').

sheep_calls_defaults(_name@0_0) ->
    'Elixir.Patina.Defaults.Sheep':calls_defaults(_name@0_0).

sheep_via(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    _witnesses_where_via@2_0 = {_witness_Animal@1_0},
    via(_witnesses_where_via@2_0, _name@0_0).

dog_via(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Dog>'(),
    _witnesses_where_via@2_0 = {_witness_Animal@1_0},
    via(_witnesses_where_via@2_0, _name@0_0).

sheep_returns_self(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    'defaults::Animal::name<defaults::Sheep>'(_witness_Animal@1_0,
                                              'defaults::Animal::returns_self'(_witness_Animal@1_0,
                                                                               _name@0_0)).

dog_returns_self(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Dog>'(),
    'defaults::Animal::name<defaults::Dog>'(_witness_Animal@1_0,
                                            'defaults::Animal::returns_self'(_witness_Animal@1_0,
                                                                             _name@0_0)).

'defaults::Combine::uses_rhs_witness'(_witness_Combine@0_0,
                                      _witnesses_where_Combine_uses_rhs_witness@1_0,
                                      _self@2_0, _other@3_0) ->
    _supertraits_Combine@4_0 = erlang:element(2,
                                              _witness_Combine@0_0),
    _witness_Value@5_0 = erlang:element(1,
                                        _supertraits_Combine@4_0),
    _vtable_Value@6_0 = erlang:element(1,
                                       _witness_Value@5_0),
    _fn_Value_value@7_0 = erlang:element(1,
                                         _vtable_Value@6_0),
    _witness_Value@8_0 = erlang:element(1,
                                        _witnesses_where_Combine_uses_rhs_witness@1_0),
    _vtable_Value@9_0 = erlang:element(1,
                                       _witness_Value@8_0),
    _fn_Value_value@10_0 = erlang:element(1,
                                          _vtable_Value@9_0),
    _fn_Value_value@7_0(_witness_Value@5_0, _self@2_0) +
        _fn_Value_value@10_0(_witness_Value@8_0, _other@3_0).

combine_via(_witnesses_where_combine_via@0_0, _a@1_0,
            _b@2_0) ->
    _witness_Value@3_0 = erlang:element(2,
                                        _witnesses_where_combine_via@0_0),
    _witness_Combine@4_0 = erlang:element(1,
                                          _witnesses_where_combine_via@0_0),
    _vtable_Combine@5_0 = erlang:element(1,
                                         _witness_Combine@4_0),
    _fn_Combine_uses_rhs_witness@6_0 = erlang:element(1,
                                                      _vtable_Combine@5_0),
    _witnesses_where_Combine_uses_rhs_witness@7_0 =
        {_witness_Value@3_0},
    _fn_Combine_uses_rhs_witness@6_0(_witness_Combine@4_0,
                                     _witnesses_where_Combine_uses_rhs_witness@7_0,
                                     _a@1_0,
                                     _b@2_0).

combine_coin_piles(_a@0_0, _b@1_0) ->
    _witness_Value@2_0 =
        'defaults::Value::$patina_witness<defaults::Coin>'(),
    _witnesses_where_Combine@3_0 = {_witness_Value@2_0},
    _witness_Combine@4_0 =
        'defaults::Combine::$patina_witness<defaults::Pile<_>>'(_witnesses_where_Combine@3_0),
    _supertraits_Combine@5_0 = erlang:element(2,
                                              _witness_Combine@4_0),
    _witness_Value@6_0 = erlang:element(1,
                                        _supertraits_Combine@5_0),
    _witnesses_where_Combine_uses_rhs_witness@7_0 =
        {_witness_Value@6_0},
    'defaults::Combine::uses_rhs_witness'(_witness_Combine@4_0,
                                          _witnesses_where_Combine_uses_rhs_witness@7_0,
                                          begin _0@8_0 = _a@0_0, _0@8_0 end,
                                          begin _0@9_0 = _b@1_0, _0@9_0 end).

combine_coin_with_note(_a@0_0, _b@1_0) ->
    _witness_Combine@2_0 =
        'defaults::Combine<defaults::Note>::$patina_witness<defaults::Coin>'(),
    _witness_Value@3_0 =
        'defaults::Value::$patina_witness<defaults::Note>'(),
    _witnesses_where_Combine_uses_rhs_witness@4_0 =
        {_witness_Value@3_0},
    'defaults::Combine::uses_rhs_witness'(_witness_Combine@2_0,
                                          _witnesses_where_Combine_uses_rhs_witness@4_0,
                                          _a@0_0,
                                          _b@1_0).

combine_note_piles_via(_a@0_0, _b@1_0) ->
    _witness_Value@2_0 =
        'defaults::Value::$patina_witness<defaults::Note>'(),
    _witnesses_where_Combine@3_0 = {_witness_Value@2_0},
    _witness_Combine@4_0 =
        'defaults::Combine::$patina_witness<defaults::Pile<_>>'(_witnesses_where_Combine@3_0),
    _supertraits_Combine@5_0 = erlang:element(2,
                                              _witness_Combine@4_0),
    _witness_Value@6_0 = erlang:element(1,
                                        _supertraits_Combine@5_0),
    _witnesses_where_combine_via@7_0 =
        {_witness_Combine@4_0, _witness_Value@6_0},
    combine_via(_witnesses_where_combine_via@7_0,
                begin _0@8_0 = _a@0_0, _0@8_0 end,
                begin _0@9_0 = _b@1_0, _0@9_0 end).

combine_coin_with_note_via(_a@0_0, _b@1_0) ->
    _witness_Combine@2_0 =
        'defaults::Combine<defaults::Note>::$patina_witness<defaults::Coin>'(),
    _witness_Value@3_0 =
        'defaults::Value::$patina_witness<defaults::Note>'(),
    _witnesses_where_combine_via@4_0 =
        {_witness_Combine@2_0, _witness_Value@3_0},
    combine_via(_witnesses_where_combine_via@4_0,
                _a@0_0,
                _b@1_0).

double(_x@0_0) ->
    _witness_Doubler@1_0 =
        'defaults::inner::Doubler::$patina_witness<defaults::N>'(),
    'Elixir.Patina.Defaults.Inner':'defaults::inner::Doubler::doubled'(_witness_Doubler@1_0,
                                                                       _x@0_0).

'defaults::Greeter::greet'(_witness_Greeter@0_0,
                           _self@1_0) ->
    _supertraits_Greeter@2_0 = erlang:element(2,
                                              _witness_Greeter@0_0),
    _witness_Named@3_0 = erlang:element(1,
                                        _supertraits_Greeter@2_0),
    _vtable_Named@4_0 = erlang:element(1,
                                       _witness_Named@3_0),
    _fn_Named_name@5_0 = erlang:element(1,
                                        _vtable_Named@4_0),
    _element@6_0 = _fn_Named_name@5_0(_witness_Named@3_0,
                                      _self@1_0),
    {<<"Hello"/utf8>>, _element@6_0}.

greet_via(_witnesses_where_greet_via@0_0,
          _greeter@1_0) ->
    _witness_Greeter@2_0 = erlang:element(1,
                                          _witnesses_where_greet_via@0_0),
    _vtable_Greeter@3_0 = erlang:element(1,
                                         _witness_Greeter@2_0),
    _fn_Greeter_greet@4_0 = erlang:element(1,
                                           _vtable_Greeter@3_0),
    _fn_Greeter_greet@4_0(_witness_Greeter@2_0,
                          _greeter@1_0).

greet(_name@0_0) ->
    _witness_Greeter@1_0 =
        'defaults::Greeter::$patina_witness<defaults::Person>'(),
    'defaults::Greeter::greet'(_witness_Greeter@1_0,
                               _name@0_0).

greet_through_witness(_name@0_0) ->
    _witness_Greeter@1_0 =
        'defaults::Greeter::$patina_witness<defaults::Person>'(),
    _witnesses_where_greet_via@2_0 = {_witness_Greeter@1_0},
    greet_via(_witnesses_where_greet_via@2_0, _name@0_0).

'defaults::Container::needs_item_witness'(_witness_Container@0_0,
                                          _witnesses_where_Container_needs_item_witness@1_0,
                                          _self@2_0) ->
    _vtable_Container@3_0 = erlang:element(1,
                                           _witness_Container@0_0),
    _fn_Container_get@4_0 = erlang:element(2,
                                           _vtable_Container@3_0),
    _witness_Describe@5_0 = erlang:element(1,
                                           _witnesses_where_Container_needs_item_witness@1_0),
    _vtable_Describe@6_0 = erlang:element(1,
                                          _witness_Describe@5_0),
    _fn_Describe_describe@7_0 = erlang:element(1,
                                               _vtable_Describe@6_0),
    _fn_Describe_describe@7_0(_witness_Describe@5_0,
                              _fn_Container_get@4_0(_witness_Container@0_0,
                                                    _self@2_0)).

first(_witnesses_where_first@0_0, _container@1_0) ->
    _witness_Describe@2_0 = erlang:element(2,
                                           _witnesses_where_first@0_0),
    _witness_Container@3_0 = erlang:element(1,
                                            _witnesses_where_first@0_0),
    _vtable_Describe@4_0 = erlang:element(1,
                                          _witness_Describe@2_0),
    _fn_Describe_describe@5_0 = erlang:element(1,
                                               _vtable_Describe@4_0),
    _vtable_Container@6_0 = erlang:element(1,
                                           _witness_Container@3_0),
    _fn_Container_get@7_0 = erlang:element(2,
                                           _vtable_Container@6_0),
    _fn_Describe_describe@5_0(_witness_Describe@2_0,
                              _fn_Container_get@7_0(_witness_Container@3_0,
                                                    _container@1_0)).

nested(_witnesses_where_nested@0_0, _container@1_0) ->
    _witness_Describe@2_0 = erlang:element(3,
                                           _witnesses_where_nested@0_0),
    _witness_Container@3_0 = erlang:element(2,
                                            _witnesses_where_nested@0_0),
    _witness_Container@4_0 = erlang:element(1,
                                            _witnesses_where_nested@0_0),
    _vtable_Describe@5_0 = erlang:element(1,
                                          _witness_Describe@2_0),
    _fn_Describe_describe@6_0 = erlang:element(1,
                                               _vtable_Describe@5_0),
    _vtable_Container@7_0 = erlang:element(1,
                                           _witness_Container@3_0),
    _fn_Container_get@8_0 = erlang:element(2,
                                           _vtable_Container@7_0),
    _vtable_Container@9_0 = erlang:element(1,
                                           _witness_Container@4_0),
    _fn_Container_get@10_0 = erlang:element(2,
                                            _vtable_Container@9_0),
    _fn_Describe_describe@6_0(_witness_Describe@2_0,
                              _fn_Container_get@8_0(_witness_Container@3_0,
                                                    _fn_Container_get@10_0(_witness_Container@4_0,
                                                                           _container@1_0))).

describe_boxed(_name@0_0) ->
    _witness_Container@1_0 =
        'defaults::Container::$patina_witness<defaults::Boxed>'(),
    _witness_Describe@2_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_Container_needs_item_witness@3_0 =
        {_witness_Describe@2_0},
    'defaults::Container::needs_item_witness'(_witness_Container@1_0,
                                              _witnesses_where_Container_needs_item_witness@3_0,
                                              begin
                                                  _0@4_0 = _name@0_0, _0@4_0
                                              end).

describe_wrapped(_name@0_0) ->
    _witness_Describe@1_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_Container@2_0 =
        {_witness_Describe@1_0},
    _witness_Container@3_0 =
        'defaults::Container::$patina_witness<defaults::Wrapped<_>>'(_witnesses_where_Container@2_0),
    'defaults::Container::needs_item_witness'(_witness_Container@3_0,
                                              _witnesses_where_Container@2_0,
                                              begin
                                                  _0@4_0 = _name@0_0, _0@4_0
                                              end).

describe_rewrapped(_name@0_0) ->
    _witness_Container@1_0 =
        'defaults::Container::$patina_witness<defaults::Rewrapped>'(),
    _witness_Describe@2_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_Container_needs_item_witness@3_0 =
        {_witness_Describe@2_0},
    'defaults::Container::needs_item_witness'(_witness_Container@1_0,
                                              _witnesses_where_Container_needs_item_witness@3_0,
                                              begin
                                                  _0@5_0 = begin
                                                               _0@4_0 =
                                                                   _name@0_0,
                                                               _0@4_0
                                                           end,
                                                  _0@5_0
                                              end).

describe_loose(_name@0_0) ->
    _witness_Container@1_0 =
        'defaults::Container::$patina_witness<defaults::Loose<_>>'(),
    _witness_Describe@2_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_Container_needs_item_witness@3_0 =
        {_witness_Describe@2_0},
    'defaults::Container::needs_item_witness'(_witness_Container@1_0,
                                              _witnesses_where_Container_needs_item_witness@3_0,
                                              begin
                                                  _0@4_0 = _name@0_0, _0@4_0
                                              end).

describe_first_loose(_name@0_0) ->
    _witness_Container@1_0 =
        'defaults::Container::$patina_witness<defaults::Loose<_>>'(),
    _witness_Describe@2_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_first@3_0 = {_witness_Container@1_0,
                                  _witness_Describe@2_0},
    first(_witnesses_where_first@3_0,
          begin _0@4_0 = _name@0_0, _0@4_0 end).

describe_nested(_name@0_0) ->
    _witness_Describe@1_0 =
        'defaults::Describe::$patina_witness<defaults::Boxed>'(),
    _witnesses_where_Container@2_0 =
        {_witness_Describe@1_0},
    _witness_Container@3_0 =
        'defaults::Container::$patina_witness<defaults::Wrapped<_>>'(_witnesses_where_Container@2_0),
    _witness_Container@4_0 =
        'defaults::Container::$patina_witness<defaults::Boxed>'(),
    _witness_Describe@5_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_nested@6_0 = {_witness_Container@3_0,
                                   _witness_Container@4_0,
                                   _witness_Describe@5_0},
    nested(_witnesses_where_nested@6_0,
           begin
               _0@8_0 = begin _0@7_0 = _name@0_0, _0@7_0 end, _0@8_0
           end).

'defaults::Maker::make'(_witness_Maker@0_0,
                        _self@1_0) ->
    <<"made"/utf8>>.

make() ->
    _witness_Maker@0_0 =
        'defaults::Maker::$patina_witness<defaults::Boxed>'(),
    _ = 'defaults::Maker::make'(_witness_Maker@0_0,
                                begin _0@1_0 = <<"unused"/utf8>>, _0@1_0 end),
    {}.

'defaults::Numbered::$patina_const::D'(_witness_Numbered@0_0) ->
    100.

'defaults::Numbered::consts'(_witness_Numbered@0_0,
                             _self@1_0) ->
    _vtable_Numbered@2_0 = erlang:element(1,
                                          _witness_Numbered@0_0),
    _const_fn_Numbered_D@3_0 = erlang:element(2,
                                              _vtable_Numbered@2_0),
    _const_fn_Numbered_C@4_0 = erlang:element(1,
                                              _vtable_Numbered@2_0),
    _const_Numbered_C@5_0 =
        _const_fn_Numbered_C@4_0(_witness_Numbered@0_0),
    _const_Numbered_D@6_0 =
        _const_fn_Numbered_D@3_0(_witness_Numbered@0_0),
    _element@7_0 = _const_Numbered_C@5_0,
    _element@8_0 = _const_Numbered_D@6_0,
    {_element@7_0, _element@8_0}.

sum(_witnesses_where_sum@0_0, __t@1_0) ->
    _witness_Numbered@2_0 = erlang:element(1,
                                           _witnesses_where_sum@0_0),
    _vtable_Numbered@3_0 = erlang:element(1,
                                          _witness_Numbered@2_0),
    _const_fn_Numbered_D@4_0 = erlang:element(2,
                                              _vtable_Numbered@3_0),
    _const_fn_Numbered_C@5_0 = erlang:element(1,
                                              _vtable_Numbered@3_0),
    _const_Numbered_C@6_0 =
        _const_fn_Numbered_C@5_0(_witness_Numbered@2_0),
    _const_Numbered_D@7_0 =
        _const_fn_Numbered_D@4_0(_witness_Numbered@2_0),
    _const_Numbered_C@6_0 + _const_Numbered_D@7_0.

one_consts() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::One>'(),
    'defaults::Numbered::consts'(_witness_Numbered@0_0,
                                 'Elixir.Patina.Defaults.One').

two_consts() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::Two>'(),
    'defaults::Numbered::consts'(_witness_Numbered@0_0,
                                 'Elixir.Patina.Defaults.Two').

plus_one_consts() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::One>'(),
    _witnesses_where_Numbered@1_0 = {_witness_Numbered@0_0},
    _witness_Numbered@2_0 =
        'defaults::Numbered::$patina_witness<defaults::Plus<_>>'(_witnesses_where_Numbered@1_0),
    'defaults::Numbered::consts'(_witness_Numbered@2_0,
                                 'Elixir.Patina.Defaults.One').

sum_two() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::Two>'(),
    _witnesses_where_sum@1_0 = {_witness_Numbered@0_0},
    sum(_witnesses_where_sum@1_0,
        'Elixir.Patina.Defaults.Two').

one_c() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::One>'(),
    _const_Numbered_C@1_0 =
        'defaults::Numbered::$patina_const::C<defaults::One>'(_witness_Numbered@0_0),
    _const_Numbered_C@1_0.

plus_two_d() ->
    _witness_Numbered@0_0 =
        'defaults::Numbered::$patina_witness<defaults::Two>'(),
    _witnesses_where_Numbered@1_0 = {_witness_Numbered@0_0},
    _witness_Numbered@2_0 =
        'defaults::Numbered::$patina_witness<defaults::Plus<_>>'(_witnesses_where_Numbered@1_0),
    _const_Numbered_D@3_0 =
        'defaults::Numbered::$patina_const::D'(_witness_Numbered@2_0),
    _const_Numbered_D@3_0.

doubled_k() ->
    _witness_Konst@0_0 =
        'defaults::Konst::$patina_witness<defaults::Holder>'(),
    _const_Konst_K@1_0 =
        'defaults::Konst::$patina_const::K<defaults::Holder>'(_witness_Konst@0_0),
    _const_DOUBLED@2_0 = _const_Konst_K@1_0 * 2,
    _const_DOUBLED@2_0.

differ(_witnesses_where_differ@0_0, _a@1_0, _b@2_0) ->
    _witness_PartialEq@3_0 = erlang:element(1,
                                            _witnesses_where_differ@0_0),
    _vtable_PartialEq@4_0 = erlang:element(1,
                                           _witness_PartialEq@3_0),
    _fn_PartialEq_ne@5_0 = erlang:element(2,
                                          _vtable_PartialEq@4_0),
    _fn_PartialEq_ne@5_0(_witness_PartialEq@3_0,
                         _a@1_0,
                         _b@2_0).

int_ne(_a@0_0, _b@1_0) ->
    _self@2_0 = _a@0_0,
    _other@3_0 = _b@1_0,
    not
        begin
            _self@4_0 = _self@2_0,
            _other@5_0 = _other@3_0,
            _self@4_0 =:= _other@5_0
        end.

str_ne(_a@0_0, _b@1_0) ->
    _self@2_0 = _a@0_0,
    _other@3_0 = _b@1_0,
    not
        begin
            _self@4_0 = _self@2_0,
            _other@5_0 = _other@3_0,
            _self@4_0 =:= _other@5_0
        end.

p_ne(_a@0_0, _b@1_0) ->
    _witness_PartialEq@2_0 =
        'core::PartialEq::$patina_witness<defaults::P>'(),
    _self@3_0 = _a@0_0,
    _other@4_0 = _b@1_0,
    not
        'core::PartialEq::eq<defaults::P>'(_witness_PartialEq@2_0,
                                           _self@3_0,
                                           _other@4_0).

p_differ(_a@0_0, _b@1_0) ->
    _witness_PartialEq@2_0 =
        'core::PartialEq::$patina_witness<defaults::P>'(),
    _witnesses_where_differ@3_0 = {_witness_PartialEq@2_0},
    differ(_witnesses_where_differ@3_0, _a@0_0, _b@1_0).

int_differ(_a@0_0, _b@1_0) ->
    _witness_PartialEq@2_0 =
        'Elixir.Patina.Core':'core::PartialEq::$patina_witness<int>'(),
    _witnesses_where_differ@3_0 = {_witness_PartialEq@2_0},
    differ(_witnesses_where_differ@3_0, _a@0_0, _b@1_0).

ring_via(_witnesses_where_ring_via@0_0, _ringer@1_0) ->
    _witness_Ring@2_0 = erlang:element(1,
                                       _witnesses_where_ring_via@0_0),
    _vtable_Ring@3_0 = erlang:element(1, _witness_Ring@2_0),
    _fn_Ring_ring@4_0 = erlang:element(1, _vtable_Ring@3_0),
    _witness_Tag@5_0 =
        'defaults::Tag::$patina_witness<defaults::Bell>'(),
    _witnesses_where_Ring_ring@6_0 = {_witness_Tag@5_0},
    _fn_Ring_ring@4_0(_witness_Ring@2_0,
                      _witnesses_where_Ring_ring@6_0,
                      _ringer@1_0,
                      'Elixir.Patina.Defaults.Bell').

ring_loud() ->
    _witness_Ring@0_0 =
        'defaults::Ring::$patina_witness<defaults::Loud>'(),
    _witnesses_where_ring_via@1_0 = {_witness_Ring@0_0},
    ring_via(_witnesses_where_ring_via@1_0,
             'Elixir.Patina.Defaults.Loud').

ring_quiet() ->
    _witness_Ring@0_0 =
        'defaults::Ring::$patina_witness<defaults::Quiet>'(),
    _witnesses_where_ring_via@1_0 = {_witness_Ring@0_0},
    ring_via(_witnesses_where_ring_via@1_0,
             'Elixir.Patina.Defaults.Quiet').

ring_quiet_directly() ->
    _witness_Ring@0_0 =
        'defaults::Ring::$patina_witness<defaults::Quiet>'(),
    _witness_Tag@1_0 =
        'defaults::Tag::$patina_witness<defaults::Bell>'(),
    _witnesses_where_Ring_ring@2_0 = {_witness_Tag@1_0},
    'defaults::Ring::ring<defaults::Quiet>'(_witness_Ring@0_0,
                                            _witnesses_where_Ring_ring@2_0,
                                            'Elixir.Patina.Defaults.Quiet',
                                            'Elixir.Patina.Defaults.Bell').

calls_required_through_pointer(_witnesses_where_calls_required_through_pointer@0_0,
                               _animal@1_0) ->
    _witness_Animal@2_0 = erlang:element(1,
                                         _witnesses_where_calls_required_through_pointer@0_0),
    _vtable_Animal@3_0 = erlang:element(1,
                                        _witness_Animal@2_0),
    _fn_Animal_calls_required@4_0 = erlang:element(3,
                                                   _vtable_Animal@3_0),
    _calls_required@6_0 = fun (_arg@5_0) ->
                                  _fn_Animal_calls_required@4_0(_witness_Animal@2_0,
                                                                _arg@5_0)
                          end,
    _calls_required@6_0(_animal@1_0).

describe_through_pointer(_name@0_0) ->
    _witness_Container@1_0 =
        'defaults::Container::$patina_witness<defaults::Loose<_>>'(),
    _witness_Describe@2_0 =
        'defaults::Describe::$patina_witness<defaults::Name>'(),
    _witnesses_where_first@3_0 = {_witness_Container@1_0,
                                  _witness_Describe@2_0},
    _describe@5_0 = fun (_arg@4_0) ->
                            first(_witnesses_where_first@3_0, _arg@4_0)
                    end,
    _describe@5_0(begin _0@6_0 = _name@0_0, _0@6_0 end).

ne_through_pointer(_a@0_0, _b@1_0) ->
    _witness_PartialEq@2_0 =
        'core::PartialEq::$patina_witness<defaults::P>'(),
    _ne@5_0 = fun (_arg@3_0, _arg@4_0) ->
                      'Elixir.Patina.Core':'core::PartialEq::ne'(_witness_PartialEq@2_0,
                                                                 _arg@3_0,
                                                                 _arg@4_0)
              end,
    _ne@5_0(_a@0_0, _b@1_0).

sheep_calls_required_through_pointer(_name@0_0) ->
    _witness_Animal@1_0 =
        'defaults::Animal::$patina_witness<defaults::Sheep>'(),
    _witnesses_where_calls_required_through_pointer@2_0 =
        {_witness_Animal@1_0},
    calls_required_through_pointer(_witnesses_where_calls_required_through_pointer@2_0,
                                   _name@0_0).

'defaults::Tag::tag<defaults::Bell>'(_witness_Tag@0_0,
                                     _self@1_0) ->
    <<"a bell"/utf8>>.

'defaults::Tag::$patina_witness<defaults::Bell>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Tag::tag<defaults::Bell>'/2},
     {},
     {}}.

'defaults::Animal::name<defaults::Sheep>'(_witness_Animal@0_0,
                                          _self@1_0) ->
    _self@1_0.

'defaults::Animal::noise<defaults::Sheep>'(_witness_Animal@0_0,
                                           _self@1_0) ->
    <<"baaaaah"/utf8>>.

'defaults::Animal::$patina_witness<defaults::Sheep>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Animal::name<defaults::Sheep>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::noise<defaults::Sheep>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::calls_required'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::calls_default'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::with_bounded_param'/4,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::returns_self'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::whisper'/2},
     {},
     {}}.

'defaults::Animal::name<defaults::Dog>'(_witness_Animal@0_0,
                                        _self@1_0) ->
    _self@1_0.

'defaults::Animal::noise<defaults::Dog>'(_witness_Animal@0_0,
                                         _self@1_0) ->
    <<"woof"/utf8>>.

'defaults::Animal::calls_required<defaults::Dog>'(_witness_Animal@0_0,
                                                  _self@1_0) ->
    _element@2_0 = _self@1_0,
    {_element@2_0, <<"barks"/utf8>>}.

'defaults::Animal::$patina_witness<defaults::Dog>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Animal::name<defaults::Dog>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::noise<defaults::Dog>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::calls_required<defaults::Dog>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::calls_default'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::with_bounded_param'/4,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::returns_self'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Animal::whisper'/2},
     {},
     {}}.

'defaults::Value::value<defaults::Coin>'(_witness_Value@0_0,
                                         _self@1_0) ->
    _self@1_0.

'defaults::Value::$patina_witness<defaults::Coin>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Value::value<defaults::Coin>'/2},
     {},
     {}}.

'defaults::Value::value<defaults::Note>'(_witness_Value@0_0,
                                         _self@1_0) ->
    _self@1_0 * 10.

'defaults::Value::$patina_witness<defaults::Note>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Value::value<defaults::Note>'/2},
     {},
     {}}.

'defaults::Value::value<defaults::Pile<_>>'(_witness_Value@0_0,
                                            _self@1_0) ->
    _where_Value@2_0 = erlang:element(3,
                                      _witness_Value@0_0),
    _witness_Value@3_0 = erlang:element(1,
                                        _where_Value@2_0),
    _vtable_Value@4_0 = erlang:element(1,
                                       _witness_Value@3_0),
    _fn_Value_value@5_0 = erlang:element(1,
                                         _vtable_Value@4_0),
    _fn_Value_value@5_0(_witness_Value@3_0, _self@1_0) + 1.

'defaults::Value::$patina_witness<defaults::Pile<_>>'(_witnesses_where_Value@0_0) ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Value::value<defaults::Pile<_>>'/2},
     {},
     _witnesses_where_Value@0_0}.

'defaults::Combine::$patina_witness<defaults::Pile<_>>'(_witnesses_where_Combine@0_0) ->
    _witness_Value@1_0 = erlang:element(1,
                                        _witnesses_where_Combine@0_0),
    _witness_Value@2_0 =
        {{fun 'Elixir.Patina.Defaults':'defaults::Value::value<defaults::Pile<_>>'/2},
         {},
         {_witness_Value@1_0}},
    {{fun 'Elixir.Patina.Defaults':'defaults::Combine::uses_rhs_witness'/4},
     {_witness_Value@2_0},
     _witnesses_where_Combine@0_0}.

'defaults::Combine<defaults::Note>::$patina_witness<defaults::Coin>'() ->
    _witness_Value@0_0 =
        {{fun 'Elixir.Patina.Defaults':'defaults::Value::value<defaults::Coin>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.Defaults':'defaults::Combine::uses_rhs_witness'/4},
     {_witness_Value@0_0},
     {}}.

'defaults::inner::Doubler::base<defaults::N>'(_witness_Doubler@0_0,
                                              _self@1_0) ->
    _self@1_0.

'defaults::inner::Doubler::$patina_witness<defaults::N>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::inner::Doubler::base<defaults::N>'/2,
      fun 'Elixir.Patina.Defaults.Inner':'defaults::inner::Doubler::doubled'/2},
     {},
     {}}.

'defaults::Named::name<defaults::Person>'(_witness_Named@0_0,
                                          _self@1_0) ->
    _self@1_0.

'defaults::Named::$patina_witness<defaults::Person>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Named::name<defaults::Person>'/2},
     {},
     {}}.

'defaults::Greeter::$patina_witness<defaults::Person>'() ->
    _witness_Named@0_0 =
        {{fun 'Elixir.Patina.Defaults':'defaults::Named::name<defaults::Person>'/2},
         {},
         {}},
    {{fun 'Elixir.Patina.Defaults':'defaults::Greeter::greet'/2},
     {_witness_Named@0_0},
     {}}.

'defaults::Describe::describe<defaults::Name>'(_witness_Describe@0_0,
                                               _self@1_0) ->
    _self@1_0.

'defaults::Describe::$patina_witness<defaults::Name>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Describe::describe<defaults::Name>'/2},
     {},
     {}}.

'defaults::Container::$patina_type::Item<defaults::Boxed>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Boxed>'(_witness_Container@0_0,
                                            _self@1_0) ->
    _self@1_0.

'defaults::Container::$patina_witness<defaults::Boxed>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Container::$patina_type::Item<defaults::Boxed>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Container::get<defaults::Boxed>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     {}}.

'defaults::Describe::describe<defaults::Boxed>'(_witness_Describe@0_0,
                                                _self@1_0) ->
    <<"boxed"/utf8>>.

'defaults::Describe::$patina_witness<defaults::Boxed>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Describe::describe<defaults::Boxed>'/2},
     {},
     {}}.

'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Wrapped<_>>'(_witness_Container@0_0,
                                                 _self@1_0) ->
    _self@1_0.

'defaults::Container::$patina_witness<defaults::Wrapped<_>>'(_witnesses_where_Container@0_0) ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Container::$patina_type::Item<defaults::Wrapped<_>>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Container::get<defaults::Wrapped<_>>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     _witnesses_where_Container@0_0}.

'defaults::Container::$patina_type::Item<defaults::Rewrapped>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Rewrapped>'(_witness_Container@0_0,
                                                _self@1_0) ->
    _witness_Container@2_0 =
        'defaults::Container::$patina_witness<defaults::Boxed>'(),
    'defaults::Container::get<defaults::Boxed>'(_witness_Container@2_0,
                                                _self@1_0).

'defaults::Container::$patina_witness<defaults::Rewrapped>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Container::$patina_type::Item<defaults::Rewrapped>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Container::get<defaults::Rewrapped>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     {}}.

'defaults::Container::$patina_type::Item<defaults::Loose<_>>'(_witness_Container@0_0) ->
    {}.

'defaults::Container::get<defaults::Loose<_>>'(_witness_Container@0_0,
                                               _self@1_0) ->
    _self@1_0.

'defaults::Container::$patina_witness<defaults::Loose<_>>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Container::$patina_type::Item<defaults::Loose<_>>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Container::get<defaults::Loose<_>>'/2,
      fun 'Elixir.Patina.Defaults':'defaults::Container::needs_item_witness'/3},
     {},
     {}}.

'defaults::Maker::$patina_witness<defaults::Boxed>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Maker::make'/2},
     {},
     {}}.

'defaults::Numbered::$patina_const::C<defaults::One>'(_witness_Numbered@0_0) ->
    1.

'defaults::Numbered::$patina_witness<defaults::One>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::C<defaults::One>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::D'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::consts'/2},
     {},
     {}}.

'defaults::Numbered::$patina_const::C<defaults::Two>'(_witness_Numbered@0_0) ->
    2.

'defaults::Numbered::$patina_const::D<defaults::Two>'(_witness_Numbered@0_0) ->
    200.

'defaults::Numbered::$patina_witness<defaults::Two>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::C<defaults::Two>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::D<defaults::Two>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::consts'/2},
     {},
     {}}.

'defaults::Numbered::$patina_const::C<defaults::Plus<_>>'(_witness_Numbered@0_0) ->
    _where_Numbered@1_0 = erlang:element(3,
                                         _witness_Numbered@0_0),
    _witness_Numbered@2_0 = erlang:element(1,
                                           _where_Numbered@1_0),
    _vtable_Numbered@3_0 = erlang:element(1,
                                          _witness_Numbered@2_0),
    _const_fn_Numbered_C@4_0 = erlang:element(1,
                                              _vtable_Numbered@3_0),
    _const_Numbered_C@5_0 =
        _const_fn_Numbered_C@4_0(_witness_Numbered@2_0),
    _const_Numbered_C@5_0 + 10.

'defaults::Numbered::$patina_witness<defaults::Plus<_>>'(_witnesses_where_Numbered@0_0) ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::C<defaults::Plus<_>>'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::$patina_const::D'/1,
      fun 'Elixir.Patina.Defaults':'defaults::Numbered::consts'/2},
     {},
     _witnesses_where_Numbered@0_0}.

'defaults::Konst::$patina_const::K<defaults::Holder>'(_witness_Konst@0_0) ->
    7.

'defaults::Konst::$patina_witness<defaults::Holder>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Konst::$patina_const::K<defaults::Holder>'/1},
     {},
     {}}.

'core::PartialEq::eq<defaults::P>'(_witness_PartialEq@0_0,
                                   _self@1_0, _other@2_0) ->
    _self@1_0 =:= _other@2_0.

'core::PartialEq::$patina_witness<defaults::P>'() ->
    {{fun 'Elixir.Patina.Defaults':'core::PartialEq::eq<defaults::P>'/3,
      fun 'Elixir.Patina.Core':'core::PartialEq::ne'/3},
     {},
     {}}.

'defaults::Ring::ring<defaults::Loud>'(_witness_Ring@0_0,
                                       _witnesses_where_Ring_ring@1_0,
                                       _self@2_0, _t@3_0) ->
    _witness_Tag@4_0 = erlang:element(1,
                                      _witnesses_where_Ring_ring@1_0),
    _vtable_Tag@5_0 = erlang:element(1, _witness_Tag@4_0),
    _fn_Tag_tag@6_0 = erlang:element(1, _vtable_Tag@5_0),
    _fn_Tag_tag@6_0(_witness_Tag@4_0, _t@3_0).

'defaults::Ring::$patina_witness<defaults::Loud>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Ring::ring<defaults::Loud>'/4},
     {},
     {}}.

'defaults::Ring::ring<defaults::Quiet>'(_witness_Ring@0_0,
                                        _witnesses_where_Ring_ring@1_0,
                                        _self@2_0, __t@3_0) ->
    <<"..."/utf8>>.

'defaults::Ring::$patina_witness<defaults::Quiet>'() ->
    {{fun 'Elixir.Patina.Defaults':'defaults::Ring::ring<defaults::Quiet>'/4},
     {},
     {}}.
