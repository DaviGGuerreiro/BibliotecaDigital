require "test_helper"

class Api::UsersControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # 
  test "Criacao de Usuario com Sucesso" do
    assert_difference('User.count', 1) do #comprova que a alteração de antes para depois da requesição foi de +1 user
      post api_users_url, params: { 
        user: { 
          email: "user1teste@gmail.com", 
          password: "senha1234", 
          password_confirmation: "senha1234" 
        } 
      }, as: :json
    end
    assert_response :created
  end
  test "Criacao de usario com falha - email invalido" do
    assert_no_difference('User.count') do #comprova o contrário do primeiro comentario
      post api_users_url params: {
        user: {
          email: "emailinvalido",
          password: "senha1234",
          password_confirmation: "senha1234"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "Criacao de usuario com falha - senha < 6 caracteres" do
    assert_no_difference('User.count') do
      post api_users_url params: {
        user: {
          email: "emailvalido@gmail.com",
          password: "123",
          password_confirmation: "123"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "Criacao de usuario com falha - email ja cadastradao" do
    assert_no_difference('User.count') do
      post api_users_url params: {
        user: {
          email: users(:two).email, #email do fixture
          password: "123456",
          password_confirmation: "123456"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
end
