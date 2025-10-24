require "test_helper"

class Api::PersonsControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "pessoa cadastrada com Sucesso" do   
    assert_difference('Person.count', 1) do
      post api_persons_url, params: {
        person: {
          name: "Pessoa Teste",
          birth_date: "2000-01-01"
        }
      }, as: :json
    end
    assert_response :created
  end
  test "falha no cadastro de pessoa - data com formato invalido" do   
    assert_no_difference('Person.count') do
      post api_persons_url, params: {
        person: {
          name: "Pessoa Teste",
          birth_date: "2000-03-101"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "falha no cadastro de pessoa - data futura" do   
    assert_no_difference('Person.count') do
      post api_persons_url, params: {
        person: {
          name: "Pessoa Teste",
          birth_date: "2040-01-01"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
end
