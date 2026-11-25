require "test_helper"

class Admin::SessionsControllerTest < ActionDispatch::IntegrationTest
  test "login page loads without admin sidebar" do
    get admin_login_path
    assert_response :success
    assert_select "form"
    assert_select "a", text: "Admin Panel", count: 0
    assert_select "a", text: "Dashboard", count: 0
  end

  test "login with correct password redirects to dashboard" do
    post admin_login_path, params: { password: "admin123" }
    assert_redirected_to admin_root_path
  end

  test "login with wrong password re-renders login" do
    post admin_login_path, params: { password: "wrongpassword" }
    assert_response :unprocessable_entity
    assert_select "form"
    assert_select "a", text: "Admin Panel", count: 0
  end

  test "logout clears session and redirects to root" do
    post admin_login_path, params: { password: "admin123" }
    delete admin_logout_path
    assert_redirected_to root_path
  end

  test "logout control is a delete button that works without Turbo" do
    post admin_login_path, params: { password: "admin123" }
    get root_path

    assert_select "form[action=?]", admin_logout_path do
      assert_select "input[name=_method][value=delete]"
      assert_select "button", text: "Logout"
    end
  end

  test "dashboard requires login" do
    get admin_root_path
    assert_redirected_to admin_login_path
  end
end
