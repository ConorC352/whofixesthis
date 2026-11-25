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
    assert_select "textarea[name=?]", "problem_category[email_template]"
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
    assert_select "textarea[name=?]", "problem_category[email_template]"
  end

  test "update with valid params saves changes" do
    category = problem_categories(:potholes)
    patch admin_category_path(category), params: { problem_category: { name: "Updated Name", description: category.description } }
    assert_redirected_to admin_categories_path
    assert_equal "Updated Name", category.reload.name
  end

  test "update saves email template and emergency details" do
    category = problem_categories(:potholes)
    template = "Subject: Road defect at [EIRCODE]\n\nDear [AGENCY],\n\nPlease investigate [YOUR ADDRESS]."

    patch admin_category_path(category), params: { problem_category: {
      name: category.name,
      description: category.description,
      email_template: template,
      emergency_phone: "999",
      emergency_guidance: "Call 999 if there is immediate danger."
    } }

    assert_redirected_to admin_categories_path
    category.reload
    assert_equal template, category.email_template
    assert_equal "999", category.emergency_phone
    assert_equal "Call 999 if there is immediate danger.", category.emergency_guidance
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
