require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "about page explains anonymous searching" do
    get about_path

    assert_response :success
    assert_select "h1", /About/
    assert_match(/Eircodes are never saved/i, response.body)
    assert_select "footer a[href=?]", about_path
  end

  test "privacy page explains data, cookies and footer link" do
    get privacy_path

    assert_response :success
    assert_select "h1", /Privacy & Cookies/
    assert_match(/anonymous lookups/i, response.body)
    assert_match(/advertising or analytics cookies/i, response.body)
    assert_select "footer a[href=?]", privacy_path
  end

  test "footer credits boundary data" do
    get root_path

    assert_response :success
    assert_select "footer", /Boundary data ©/
    assert_select "footer a[href=?]", "https://www.tailte.ie/", text: "Tailte Éireann"
    assert_select "footer a[href=?]", "https://creativecommons.org/licenses/by/4.0/", text: "CC BY 4.0"
  end
end
