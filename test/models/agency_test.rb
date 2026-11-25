require "test_helper"

class AgencyTest < ActiveSupport::TestCase
  test "valid with all required fields" do
    agency = Agency.new(
      name: "Test Agency",
      description: "A test agency",
      phone: "01 999 9999",
      council: councils(:dublin_city)
    )
    assert agency.valid?
  end

  test "invalid without name" do
    agency = Agency.new(description: "desc", phone: "01 111 1111", council: councils(:dublin_city))
    assert_not agency.valid?
    assert_includes agency.errors[:name], "can't be blank"
  end

  test "invalid without description" do
    agency = Agency.new(name: "Test Agency", phone: "01 111 1111", council: councils(:dublin_city))
    assert_not agency.valid?
    assert_includes agency.errors[:description], "can't be blank"
  end

  test "invalid without phone" do
    agency = Agency.new(name: "Test Agency", description: "desc", council: councils(:dublin_city))
    assert_not agency.valid?
    assert_includes agency.errors[:phone], "can't be blank"
  end

  test "invalid without council" do
    agency = Agency.new(name: "Test Agency", description: "desc", phone: "01 111 1111")
    assert_not agency.valid?
  end

  test "name must be unique" do
    Agency.create!(name: "Unique Agency", description: "desc", phone: "01 111 1111", council: councils(:dublin_city))
    duplicate = Agency.new(name: "Unique Agency", description: "desc2", phone: "01 222 2222", council: councils(:cork_city))
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end

  test "belongs to council" do
    agency = agencies(:dublin_roads)
    assert_equal councils(:dublin_city), agency.council
  end

  test "has many problem categories through mappings" do
    agency = agencies(:dublin_roads)
    assert_includes agency.problem_categories, problem_categories(:potholes)
  end

  test "recently verified contacts are fresh" do
    agency = agencies(:dublin_roads)
    agency.update!(last_verified_at: 1.month.ago)

    assert_equal :fresh, agency.verification_state
    assert_not agency.needs_verification?
    assert_match(/Contact verified/, agency.verification_label)
  end

  test "contacts older than six months need checking" do
    agency = agencies(:dublin_roads)
    agency.update!(last_verified_at: 7.months.ago)

    assert_equal :stale, agency.verification_state
    assert agency.needs_verification?
    assert_match(/needs checking/, agency.verification_label)
  end

  test "contacts without a verification date need checking" do
    agency = agencies(:dublin_roads)
    agency.update!(last_verified_at: nil)

    assert_equal :unknown, agency.verification_state
    assert agency.needs_verification?
    assert_match(/not recorded/, agency.verification_label)
  end

  test "ignored link warnings are excluded from attention scope" do
    agency = agencies(:dublin_roads)
    agency.update_columns(link_status: "broken", link_error: "HTTP 403")

    assert_includes Agency.links_needing_attention, agency

    agency.update!(link_ignored_at: Time.current)

    assert_not_includes Agency.links_needing_attention, agency
    assert agency.link_ignored?
    assert_not agency.link_issue?
    assert_equal "Link warning ignored", agency.link_label
  end
end
