require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "about page explains anonymous searching" do
    get about_path

    assert_response :success
    assert_select "h1", /About/
    assert_match(/Eircodes are never saved/i, response.body)
    assert_select "footer a[href=?]", about_path
  end
end
