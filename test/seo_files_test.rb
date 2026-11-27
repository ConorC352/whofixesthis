require "test_helper"

class SeoFilesTest < ActionDispatch::IntegrationTest
  test "sitemap lists canonical public pages" do
    get "/sitemap.xml"

    assert_response :success
    assert_equal [
      "https://whofixesthis.ie/",
      "https://whofixesthis.ie/browse",
      "https://whofixesthis.ie/stats",
      "https://whofixesthis.ie/about",
      "https://whofixesthis.ie/privacy"
    ], Nokogiri::XML(response.body).css("url loc").map(&:text)
  end

  test "robots blocks admin and points to sitemap" do
    get "/robots.txt"

    assert_response :success
    assert_includes response.body, "Disallow: /admin"
    assert_includes response.body, "Sitemap: https://whofixesthis.ie/sitemap.xml"
  end

  test "homepage includes Google verification meta tag" do
    get root_path

    assert_response :success
    assert_select "meta[name=\"google-site-verification\"][content=\"kgx9n5XleGqFoxzFtd_kHmsyc85qAAY4o8TWZkx7ARA\"]", count: 1
  end
end
