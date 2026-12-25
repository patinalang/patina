ExUnit.start()

defmodule MultiImplTest do
  use ExUnit.Case

  alias Patina.MultiImpl

  test "a generic call selects the impl through the witness" do
    assert 100 == MultiImpl.from_fahrenheit(212)
    assert 27 == MultiImpl.from_kelvin(300)
  end

  test "a static call selects the impl through the witness" do
    assert 27 == MultiImpl.from_kelvin_static(300)
  end

  test "each impl has its own function" do
    fahrenheit =
      MultiImpl."core::convert::From<multi_impl::Fahrenheit>::$patina_witness<multi_impl::Celsius>"()

    kelvin =
      MultiImpl."core::convert::From<multi_impl::Kelvin>::$patina_witness<multi_impl::Celsius>"()

    assert 100 ==
             MultiImpl."core::convert::From<multi_impl::Fahrenheit>::from<multi_impl::Celsius>"(
               fahrenheit,
               212
             )

    assert -61 ==
             MultiImpl."core::convert::From<multi_impl::Kelvin>::from<multi_impl::Celsius>"(
               kelvin,
               212
             )

    {{from}, {}, {}} = fahrenheit
    assert 100 == from.(fahrenheit, 212)
    {{from}, {}, {}} = kelvin
    assert -61 == from.(kelvin, 212)
  end
end
