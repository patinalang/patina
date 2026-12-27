-file("tests/ui/src/flow_control/match/binary_patter"
      "n.pt",
      1).

-module('Elixir.Patina.BinaryPattern').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export(['__info__'/1,
         bin_rest/1,
         bits_rest/1,
         bits_unit_is_binary_unit/1,
         captured/1,
         chars/1,
         decode/1,
         encoded_prefix/1,
         encoded_strings_make_bin/0,
         first_byte/1,
         has_magic/1,
         main/0,
         nested/0,
         numbers/0,
         partial_bytes_make_bits/1,
         payload_with_header_length/2,
         pinned_bitstring_matches_exactly/2,
         rotate/1,
         shifts/1,
         sized_map_key/2,
         split/1,
         split_scaled/3,
         str_rest/1,
         term_matches_like_bits/1,
         term_rest/1,
         utf8_segments_make_str/2,
         whole_bytes_make_bin/2]).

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

bin_rest(_s@0_0) ->
    case _s@0_0 of
        <<_:8/integer, _rest@1_0/binary>> -> _rest@1_0;
        _ -> <<>>
    end.

bits_rest(_b@0_0) ->
    case _b@0_0 of
        <<_:4/integer, _rest@1_0/bitstring>> -> _rest@1_0;
        _ -> <<>>
    end.

bits_unit_is_binary_unit(_b@0_0) ->
    case _b@0_0 of
        <<_first@1_0:1/binary-unit:4,
          _rest@2_0/binary-unit:4>> ->
            {_first@1_0, _rest@2_0};
        _ -> {<<>>, <<>>}
    end.

captured(_b@0_0) ->
    _element@2_0 = case _b@0_0 of
                       <<_x@1_0:8/integer>> -> _x@1_0;
                       _ -> -1
                   end,
    _element@4_0 = case _b@0_0 of
                       <<_:8/integer, _x@3_0:8/integer>> -> _x@3_0;
                       _ -> -1
                   end,
    {_element@2_0, _element@4_0, {<<1:8/integer>>, 2}}.

chars(_b@0_0) ->
    case _b@0_0 of
        <<_a@1_0/utf16, _b@2_0/utf32-little,
          _rest@3_0/binary>> ->
            {_a@1_0, _b@2_0, _rest@3_0};
        _ -> {$?, $?, <<>>}
    end.

decode(_b@0_0) ->
    case _b@0_0 of
        <<_x@1_0:8/integer-signed, _f@2_0:16/float,
          _rest@3_0/binary-unit:16>> ->
            {_x@1_0, _f@2_0, _rest@3_0};
        _ -> {0, 0.0, <<>>}
    end.

encoded_prefix(_b@0_0) ->
    case _b@0_0 of
        <<"łą"/utf16, _rest@1_0/binary>> -> _rest@1_0;
        _ -> <<>>
    end.

encoded_strings_make_bin() ->
    <<"łącko"/utf16, "ok"/utf32-little>>.

first_byte(_b@0_0) ->
    case _b@0_0 of
        <<_x@1_0:8/integer>> -> _x@1_0;
        <<_x@2_0:8/integer, _:8/integer>> -> _x@2_0 + 1;
        _ -> 0
    end.

has_magic(_b@0_0) ->
    case _b@0_0 of
        <<"PT"/utf8, _/binary>> -> true;
        _ -> false
    end.

main() -> {}.

nested() -> <<1:8/integer, 2:8/integer, 3:8/integer>>.

numbers() ->
    <<(-1):8/integer-signed, 1.5:16/float,
      2.5:32/float-little, 1000:16/integer-little>>.

partial_bytes_make_bits(_n@0_0) ->
    <<1:3/integer, (_n@0_0 + 1):2/integer-unit:4>>.

payload_with_header_length(_header@0_0, _data@1_0) ->
    case [] of
        {'$patina_label_0', _jump_value@5_0} -> _jump_value@5_0;
        _ ->
            _len@2_0 = {},
            case _header@0_0 of
                <<_len@2_1:8/integer, _/binary>> -> {};
                _ ->
                    _branch_value@3_0 = begin
                                            '$patina_marker':jump('$patina_label_0',
                                                                  <<>>),
                                            []
                                        end,
                    _len@2_1 = _len@2_0,
                    _branch_value@3_0
            end,
            case _data@1_0 of
                <<_payload@4_0:_len@2_1/binary, _/binary>> ->
                    _payload@4_0;
                _ -> <<>>
            end
    end.

pinned_bitstring_matches_exactly(_b@0_0, _tag@1_0) ->
    case _b@0_0 of
        <<1:8/integer,
          _tag@1_0:(erlang:byte_size(_tag@1_0))/binary>> ->
            true;
        _ -> false
    end.

rotate(_b@0_0) ->
    case _b@0_0 of
        <<_first@1_0:8/integer, _rest@2_0/binary>> ->
            _rest@2_1 = <<_rest@2_0/binary, _first@1_0:8/integer>>,
            _rest@2_1;
        _ -> _b@0_0
    end.

shifts(_a@0_0) ->
    _shifted@1_0 = _a@0_0 bsl 2,
    _b@2_0 = <<(_a@0_0 bsr 2):8/integer,
               (_a@0_0 bsl 3):8/integer>>,
    _element@3_0 = <<1:8/integer>> =:= <<1:8/integer>>,
    {_shifted@1_0, _b@2_0, _element@3_0}.

sized_map_key(_m@0_0, _n@1_0) ->
    case _m@0_0 of
        #{<<1:_n@1_0/integer>> := _v@2_0} -> _v@2_0;
        _ -> -1
    end.

split(_b@0_0) ->
    case _b@0_0 of
        <<_len@1_0:8/integer, _payload@2_0:_len@1_0/binary,
          _rest@3_0/binary>> ->
            {_payload@2_0, _rest@3_0};
        _ -> {<<>>, <<>>}
    end.

split_scaled(_b@0_0, _n@1_0, _k@2_0) ->
    case _b@0_0 of
        <<_payload@3_0:(_n@1_0 * _k@2_0)/binary,
          _rest@4_0/binary>> ->
            {_payload@3_0, _rest@4_0};
        _ -> {<<>>, <<>>}
    end.

str_rest(_s@0_0) ->
    case _s@0_0 of
        <<"é"/utf8, _/utf8, _rest@1_0/binary>> -> _rest@1_0;
        _ -> <<""/utf8>>
    end.

term_matches_like_bits(_t@0_0) ->
    case _t@0_0 of
        <<_a@1_0:8/integer, _rest@2_0/binary>> ->
            {_a@1_0, _rest@2_0};
        <<_a@3_0:3/integer, _rest@4_0/bitstring>> ->
            _element@5_0 = _a@3_0 + 100,
            {_element@5_0, _rest@4_0};
        _ -> {-1, <<>>}
    end.

term_rest(_t@0_0) ->
    case _t@0_0 of
        <<_:8/integer, _rest@1_0/bitstring>> -> _rest@1_0;
        _ -> <<>>
    end.

utf8_segments_make_str(_name@0_0, _c@1_0) ->
    <<"Hi, "/utf8, _name@0_0/binary, _c@1_0/utf8,
      33:8/integer>>.

whole_bytes_make_bin(_n@0_0, _c@1_0) ->
    <<_n@0_0:16/integer, _c@1_0/utf16, _c@1_0/utf32-little,
      1.5:32/float, 255>>.
