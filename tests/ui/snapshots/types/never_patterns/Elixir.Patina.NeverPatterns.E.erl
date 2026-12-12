-file("tests/ui/src/types/never_patterns.pt", 1).

-module('Elixir.Patina.NeverPatterns.E').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record([]).

-export([]).
