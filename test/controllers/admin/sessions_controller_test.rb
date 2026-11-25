require "test_helper"

class Admin::SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @original_cache = Rails.cache
    Rails.cache = ActiveSupport::Cache::MemoryStore.new
  end

  teardown do
    Rails.cache = @original_cache
  end

  test "valid password logs in and shows admin navigation" do
    post admin_login_path, params: { password: "admin123" }
    assert_redirected_to admin_root_path

    get root_path
    assert_response :success
    assert_select "a[href=?]", admin_root_path, text: "Admin"
    assert_select "form[action=?]", admin_logout_path do
      assert_select "input[name=_method][value=delete]"
      assert_select "button", text: "Logout"
    end
  end

  test "invalid password does not log in" do
    post admin_login_path, params: { password: "wrong-password" }

    assert_response :unprocessable_entity
    assert_select "div", text: /Invalid password/

    get admin_root_path
    assert_redirected_to admin_login_path
  end

  test "repeated failures temporarily lock the login form" do
    5.times do
      post admin_login_path, params: { password: "wrong-password" }
      assert_response :unprocessable_entity
    end

    post admin_login_path, params: { password: "admin123" }

    assert_response :too_many_requests
    assert_select "div", text: /Too many failed attempts/
  end

  test "successful login clears failed attempts" do
    4.times do
      post admin_login_path, params: { password: "wrong-password" }
      assert_response :unprocessable_entity
    end

    post admin_login_path, params: { password: "admin123" }
    assert_redirected_to admin_root_path

    delete admin_logout_path
    assert_redirected_to root_path

    post admin_login_path, params: { password: "admin123" }
    assert_redirected_to admin_root_path
  end
end
