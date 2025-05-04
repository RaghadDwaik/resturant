require "test_helper"

class WebsiteInfosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @website_info = website_infos(:one)
  end

  test "should get index" do
    get website_infos_url
    assert_response :success
  end

  test "should get new" do
    get new_website_info_url
    assert_response :success
  end

  test "should create website_info" do
    assert_difference("WebsiteInfo.count") do
      post website_infos_url, params: { website_info: {} }
    end

    assert_redirected_to website_info_url(WebsiteInfo.last)
  end

  test "should show website_info" do
    get website_info_url(@website_info)
    assert_response :success
  end

  test "should get edit" do
    get edit_website_info_url(@website_info)
    assert_response :success
  end

  test "should update website_info" do
    patch website_info_url(@website_info), params: { website_info: {} }
    assert_redirected_to website_info_url(@website_info)
  end

  test "should destroy website_info" do
    assert_difference("WebsiteInfo.count", -1) do
      delete website_info_url(@website_info)
    end

    assert_redirected_to website_infos_url
  end
end
