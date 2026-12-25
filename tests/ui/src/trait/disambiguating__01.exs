ExUnit.start()

defmodule Disambiguating01Test do
  use ExUnit.Case

  alias Patina.Disambiguating01
  alias Patina.Disambiguating01.Form

  @username_witness Disambiguating01."disambiguating__01::UsernameWidget::$patina_witness<disambiguating__01::Form>"()
  @age_witness Disambiguating01."disambiguating__01::AgeWidget::$patina_witness<disambiguating__01::Form>"()

  defp form, do: {Form, "rustacean", 28}

  test "main's assert_eq!s pass" do
    assert {} == Disambiguating01.main()
  end

  test "UsernameWidget::get returns the username" do
    assert "rustacean" ==
             Disambiguating01."disambiguating__01::UsernameWidget::get<disambiguating__01::Form>"(
               @username_witness,
               form()
             )
  end

  test "AgeWidget::get returns the age" do
    assert 28 ==
             Disambiguating01."disambiguating__01::AgeWidget::get<disambiguating__01::Form>"(
               @age_witness,
               form()
             )
  end
end
