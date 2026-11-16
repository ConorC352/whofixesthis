require "test_helper"

class Admin::CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    post admin_login_path, params: { password: "admin123" }
  end

  test "index lists all categories" do
    get admin_categories_path
    assert_response :success
    assert_select "h1", text: /Problem Categories/
  end

  test "new renders form" do
    get new_admin_category_path
    assert_response :success
    assert_select "form"
  end

  test "create with valid params adds category" do
    assert_difference "ProblemCategory.count", 1 do
      post admin_categories_path, params: { problem_category: { name: "New Category", description: "A new test category" } }
    end
    assert_redirected_to admin_categories_path
  end

  test "create with blank name re-renders form" do
    assert_no_difference "ProblemCategory.count" do
      post admin_categories_path, params: { problem_category: { name: "", description: "desc" } }
    end
    assert_response :unprocessable_entity
  end

  test "edit renders pre-filled form" do
    category = problem_categories(:potholes)
    get edit_admin_category_path(category)
    assert_response :success
    assert_select "input[value=?]", category.name
  end

  test "update with valid params saves changes" do
    category = problem_categories(:potholes)
    patch admin_category_path(category), params: { problem_category: { name: "Updated Name", description: category.description } }
    assert_redirected_to admin_categories_path
    assert_equal "Updated Name", category.reload.name
  end

  test "destroy removes category" do
    category = problem_categories(:drainage)
    assert_difference "ProblemCategory.count", -1 do
      delete admin_category_path(category)
    end
    assert_redirected_to admin_categories_path
  end

  test "redirects to login when not authenticated" do
    delete admin_logout_path
    get admin_categories_path
    assert_redirected_to admin_login_path
  end
end
