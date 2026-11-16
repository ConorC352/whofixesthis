require "test_helper"

class CouncilTest < ActiveSupport::TestCase
  test "valid with all required fields" do
    council = Council.new(name: "Galway City Council", county: "Galway", website: "https://www.galwaycity.ie")
    assert council.valid?
  end

  test "invalid without name" do
    council = Council.new(county: "Galway", website: "https://www.galwaycity.ie")
    assert_not council.valid?
    assert_includes council.errors[:name], "can't be blank"
  end

  test "invalid without county" do
    council = Council.new(name: "Galway City Council", website: "https://www.galwaycity.ie")
    assert_not council.valid?
    assert_includes council.errors[:county], "can't be blank"
  end

  test "invalid without website" do
    council = Council.new(name: "Galway City Council", county: "Galway")
    assert_not council.valid?
    assert_includes council.errors[:website], "can't be blank"
  end

  test "name must be unique" do
    Council.create!(name: "Test Council", county: "Dublin", website: "https://test.ie")
    duplicate = Council.new(name: "Test Council", county: "Cork", website: "https://test2.ie")
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end

  test "has many agencies" do
    council = councils(:dublin_city)
    assert_respond_to council, :agencies
  end
end
