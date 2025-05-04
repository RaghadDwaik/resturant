require "application_system_test_case"

class WebsiteInfosTest < ApplicationSystemTestCase
  setup do
    @website_info = website_infos(:one)
  end

  test "visiting the index" do
    visit website_infos_url
    assert_selector "h1", text: "Website infos"
  end

  test "should create website info" do
    visit website_infos_url
    click_on "New website info"

    click_on "Create Website info"

    assert_text "Website info was successfully created"
    click_on "Back"
  end

  test "should update Website info" do
    visit website_info_url(@website_info)
    click_on "Edit this website info", match: :first

    click_on "Update Website info"

    assert_text "Website info was successfully updated"
    click_on "Back"
  end

  test "should destroy Website info" do
    visit website_info_url(@website_info)
    click_on "Destroy this website info", match: :first

    assert_text "Website info was successfully destroyed"
  end
end
