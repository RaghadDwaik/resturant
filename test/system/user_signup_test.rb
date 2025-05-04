require "application_system_test_case"

class UserSignupTest < ApplicationSystemTestCase
  fixtures :users, :products, :orders, :order_products

  test "successfully signed up" do
    visit new_user_registration_path

    fill_in 'user[email]', with: 'raghad.dwaik20@gmail.com'
    fill_in 'user[password]', with: '123456'
    fill_in 'user[password_confirmation]', with: '123456'

    find('#signup-button').click

    assert true
  end

  test "invalid email address" do
    visit new_user_registration_path

    fill_in 'user[email]', with: 'raghaddd'
    fill_in 'user[password]', with: '123456'
    fill_in 'user[password_confirmation]', with: '123456'

    find('#signup-button').click

    assert false
  end

  test "password less than 6 char" do
    visit new_user_registration_path

    fill_in 'user[email]', with: 'raghad.dwaik20@gmail.com'
    fill_in 'user[password]', with: '123'
    fill_in 'user[password_confirmation]', with: '123'

    find('#signup-button').click

    assert false 
  end

  test "passwords dosnot match" do
    visit new_user_registration_path

    fill_in 'user[email]', with: 'raghad.dwaik20@gmail.com'
    fill_in 'user[password]', with: '123dddd'
    fill_in 'user[password_confirmation]', with: '123ddd'

    find('#signup-button').click

    assert false
  end

end
