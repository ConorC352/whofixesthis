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

  test "layout links favicon files" do
    get root_path

    assert_response :success
    assert_select "link[rel=\"icon\"][href=\"/favicon.ico\"][sizes=\"any\"]", count: 1
    assert_select "link[rel=\"icon\"][type=\"image/png\"][sizes=\"32x32\"][href=\"/favicon-32x32.png\"]", count: 1
    assert_select "link[rel=\"icon\"][type=\"image/svg+xml\"][href=\"/favicon.svg\"]", count: 1
    assert File.exist?(Rails.root.join("public/favicon.svg"))
    assert File.exist?(Rails.root.join("public/favicon-32x32.png"))
    assert File.exist?(Rails.root.join("public/favicon.ico"))

    get "/favicon.svg"
    assert_response :success
    assert_equal "image/svg+xml", response.media_type

    get "/favicon.ico"
    assert_response :success
  end
end
