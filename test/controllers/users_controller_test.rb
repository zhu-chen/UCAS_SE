require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:student)
  end

  test "should get new" do
    get new_user_path
    assert_response :success
  end

  test "should get show when logged in" do
    log_in_as(@user)
    get user_path(@user)
    assert_response :success
  end

  test "should redirect show when not logged in" do
    get user_path(@user)
    assert_redirected_to login_path
  end
end
