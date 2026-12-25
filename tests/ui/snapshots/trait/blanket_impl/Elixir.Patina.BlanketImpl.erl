-file("tests/ui/src/trait/blanket_impl.pt", 1).

-module('Elixir.Patina.BlanketImpl').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         'blanket_impl::Describe::shout'/2,
         describe_int/1,
         shout_str/1,
         describe_generic_int/1,
         describe_pair/2,
         shout_pair_generic/2,
         twice_str/1,
         twice_generic_pair/2,
         'blanket_impl::Show::show<int>'/2,
         'blanket_impl::Show::$patina_witness<int>'/0,
         'blanket_impl::Show::show<str>'/2,
         'blanket_impl::Show::$patina_witness<str>'/0,
         'blanket_impl::Describe::describe<_>'/2,
         'blanket_impl::Describe::$patina_witness<_>'/1,
         'blanket_impl::Describe::describe<(int, str)>'/2,
         'blanket_impl::Describe::$patina_witness<(int, str)>'/0]).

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

'blanket_impl::Describe::shout'(_witness_Describe@0_0,
                                _self@1_0) ->
    _vtable_Describe@2_0 = erlang:element(1,
                                          _witness_Describe@0_0),
    _fn_Describe_describe@3_0 = erlang:element(1,
                                               _vtable_Describe@2_0),
    <<(_fn_Describe_describe@3_0(_witness_Describe@0_0,
                                 _self@1_0))/binary,
      "!"/utf8>>.

wrap(_s@0_0) -> <<"<"/utf8, _s@0_0/binary, ">"/utf8>>.

describe_generic(_witnesses_where_describe_generic@0_0,
                 _t@1_0) ->
    _witness_Describe@2_0 = erlang:element(1,
                                           _witnesses_where_describe_generic@0_0),
    _vtable_Describe@3_0 = erlang:element(1,
                                          _witness_Describe@2_0),
    _fn_Describe_describe@4_0 = erlang:element(1,
                                               _vtable_Describe@3_0),
    _fn_Describe_describe@4_0(_witness_Describe@2_0,
                              _t@1_0).

twice_generic(_witnesses_where_twice_generic@0_0,
              _t@1_0) ->
    _witness_Twice@2_0 = erlang:element(1,
                                        _witnesses_where_twice_generic@0_0),
    _vtable_Twice@3_0 = erlang:element(1,
                                       _witness_Twice@2_0),
    _fn_Twice_twice@4_0 = erlang:element(1,
                                         _vtable_Twice@3_0),
    _fn_Twice_twice@4_0(_witness_Twice@2_0, _t@1_0).

describe_int(_n@0_0) ->
    _witness_Show@1_0 =
        'blanket_impl::Show::$patina_witness<int>'(),
    _witnesses_where_Describe@2_0 = {_witness_Show@1_0},
    _witness_Describe@3_0 =
        'blanket_impl::Describe::$patina_witness<_>'(_witnesses_where_Describe@2_0),
    'blanket_impl::Describe::describe<_>'(_witness_Describe@3_0,
                                          _n@0_0).

shout_str(_s@0_0) ->
    _witness_Show@1_0 =
        'blanket_impl::Show::$patina_witness<str>'(),
    _witnesses_where_Describe@2_0 = {_witness_Show@1_0},
    _witness_Describe@3_0 =
        'blanket_impl::Describe::$patina_witness<_>'(_witnesses_where_Describe@2_0),
    'blanket_impl::Describe::shout'(_witness_Describe@3_0,
                                    _s@0_0).

describe_generic_int(_n@0_0) ->
    _witness_Show@1_0 =
        'blanket_impl::Show::$patina_witness<int>'(),
    _witnesses_where_Describe@2_0 = {_witness_Show@1_0},
    _witness_Describe@3_0 =
        'blanket_impl::Describe::$patina_witness<_>'(_witnesses_where_Describe@2_0),
    _witnesses_where_describe_generic@4_0 =
        {_witness_Describe@3_0},
    describe_generic(_witnesses_where_describe_generic@4_0,
                     _n@0_0).

describe_pair(_n@0_0, _s@1_0) ->
    _witness_Describe@2_0 =
        'blanket_impl::Describe::$patina_witness<(int, str)>'(),
    'blanket_impl::Describe::describe<(int, str)>'(_witness_Describe@2_0,
                                                   {_n@0_0, _s@1_0}).

shout_pair_generic(_n@0_0, _s@1_0) ->
    _witness_Describe@2_0 =
        'blanket_impl::Describe::$patina_witness<(int, str)>'(),
    _witnesses_where_describe_generic@3_0 =
        {_witness_Describe@2_0},
    <<(describe_generic(_witnesses_where_describe_generic@3_0,
                        {_n@0_0, _s@1_0}))/binary,
      ('blanket_impl::Describe::shout'(_witness_Describe@2_0,
                                       {_n@0_0, _s@1_0}))/binary>>.

twice_str(_s@0_0) ->
    _witness_Show@1_0 =
        'blanket_impl::Show::$patina_witness<str>'(),
    _witnesses_where_Describe@2_0 = {_witness_Show@1_0},
    _witness_Describe@3_0 =
        'blanket_impl::Describe::$patina_witness<_>'(_witnesses_where_Describe@2_0),
    _witnesses_where_Twice@4_0 = {_witness_Describe@3_0},
    _witness_Twice@5_0 =
        'Elixir.Patina.BlanketImpl.Nested':'blanket_impl::nested::Twice::$patina_witness<_>'(_witnesses_where_Twice@4_0),
    'Elixir.Patina.BlanketImpl.Nested':'blanket_impl::nested::Twice::twice<_>'(_witness_Twice@5_0,
                                                                               _s@0_0).

twice_generic_pair(_n@0_0, _s@1_0) ->
    _witness_Describe@2_0 =
        'blanket_impl::Describe::$patina_witness<(int, str)>'(),
    _witnesses_where_Twice@3_0 = {_witness_Describe@2_0},
    _witness_Twice@4_0 =
        'Elixir.Patina.BlanketImpl.Nested':'blanket_impl::nested::Twice::$patina_witness<_>'(_witnesses_where_Twice@3_0),
    _witnesses_where_twice_generic@5_0 =
        {_witness_Twice@4_0},
    twice_generic(_witnesses_where_twice_generic@5_0,
                  {_n@0_0, _s@1_0}).

'blanket_impl::Show::show<int>'(_witness_Show@0_0,
                                _self@1_0) ->
    <<"an int"/utf8>>.

'blanket_impl::Show::$patina_witness<int>'() ->
    {{fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Show::show<int>'/2},
     {},
     {}}.

'blanket_impl::Show::show<str>'(_witness_Show@0_0,
                                _self@1_0) ->
    _self@1_0.

'blanket_impl::Show::$patina_witness<str>'() ->
    {{fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Show::show<str>'/2},
     {},
     {}}.

'blanket_impl::Describe::describe<_>'(_witness_Describe@0_0,
                                      _self@1_0) ->
    _where_Describe@2_0 = erlang:element(3,
                                         _witness_Describe@0_0),
    _witness_Show@3_0 = erlang:element(1,
                                       _where_Describe@2_0),
    _vtable_Show@4_0 = erlang:element(1, _witness_Show@3_0),
    _fn_Show_show@5_0 = erlang:element(1, _vtable_Show@4_0),
    wrap(_fn_Show_show@5_0(_witness_Show@3_0, _self@1_0)).

'blanket_impl::Describe::$patina_witness<_>'(_witnesses_where_Describe@0_0) ->
    {{fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Describe::describe<_>'/2,
      fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Describe::shout'/2},
     {},
     _witnesses_where_Describe@0_0}.

'blanket_impl::Describe::describe<(int, str)>'(_witness_Describe@0_0,
                                               _self@1_0) ->
    _witness_Show@2_0 =
        'blanket_impl::Show::$patina_witness<int>'(),
    _witness_Show@3_0 =
        'blanket_impl::Show::$patina_witness<str>'(),
    <<('blanket_impl::Show::show<int>'(_witness_Show@2_0,
                                       erlang:element(1, _self@1_0)))/binary,
      " and "/utf8,
      ('blanket_impl::Show::show<str>'(_witness_Show@3_0,
                                       erlang:element(2, _self@1_0)))/binary>>.

'blanket_impl::Describe::$patina_witness<(int, str)>'() ->
    {{fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Describe::describe<(int, str)>'/2,
      fun 'Elixir.Patina.BlanketImpl':'blanket_impl::Describe::shout'/2},
     {},
     {}}.
