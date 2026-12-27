ExUnit.start()

defmodule ModuleAttrTest do
  use ExUnit.Case

  test "module overrides apply to transparent struct modules" do
    assert ModuleAttr.Person.name("Patina") == "Patina"
    assert ModuleAttr.Person.__info__(:struct) == nil
  end

  test "module overrides apply to enums" do
    assert :module_attr_web_event.click(10, 20) == {:"module_attr_web_event.Click", 10, 20}
  end

  test "module overrides apply to modules" do
    assert :module_attr_helpers.answer() == 42
  end
end
