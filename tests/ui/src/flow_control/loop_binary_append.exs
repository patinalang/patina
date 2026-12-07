ExUnit.start()

defmodule LoopBinaryAppendTest do
  use ExUnit.Case

  alias Patina.LoopBinaryAppend

  test "the loop builds the binary" do
    assert LoopBinaryAppend.repeat("ab", 3) == "ababab"
    assert LoopBinaryAppend.repeat("ab", 0) == ""
  end

  test "the loop appends to its accumulator in place" do
    {:beam_file, _, _, _, _, functions} = :beam_disasm.file(:code.which(LoopBinaryAppend))

    appends =
      for {:function, name, _, _, code} <- functions,
          String.contains?(Atom.to_string(name), "$patina_loop"),
          {:bs_create_bin, _, _, _, _, _, {:list, [{:atom, kind} | _]}} <- code,
          do: kind

    assert appends == [:private_append]
  end
end
