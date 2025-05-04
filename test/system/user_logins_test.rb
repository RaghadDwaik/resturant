require "application_system_test_case"

class UserLoginsTest < ApplicationSystemTestCase
  fixtures :users, :products, :orders, :order_products

  test "successfully logged in" do
    visit new_user_session_path

    fill_in 'user[email]', with: 'raghad.dwaik22@gmail.com'
    fill_in 'user[password]', with: '123456'

    find('#login-button').click

    assert true
  end

  test "invalid email" do
    visit new_user_session_path

    fill_in 'user[email]', with: 'raghadddd' 
    fill_in 'user[password]', with: '123456'

    find('#login-button').click

    assert false
  end

  test "incorrect password" do
    visit new_user_session_path

    fill_in 'user[email]', with: 'raghad.dwaik22@gmail.com ' 
    fill_in 'user[password]', with: '1255555'

    find('#login-button').click

    assert false
  end

  test "incorrect email" do
    visit new_user_session_path

    fill_in 'user[email]', with: 'raghad.dwaik@gmail.com ' 
    fill_in 'user[password]', with: '1255555'

    find('#login-button').click

    assert false
  end



end
