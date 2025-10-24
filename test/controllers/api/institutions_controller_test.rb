require "test_helper"

class Api::InstitutionsControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "instituicao cadastrada com Sucesso" do   
    assert_difference('Institution.count', 1) do
      post api_institutions_url, params: {
        institution: {
          name: "Instituicao Teste",
          city: "Cidade Teste"
        }
      }, as: :json
    end
    assert_response :created
  end
  test "Falha no cadastro da instituicao - nome pequeno" do   
    assert_no_difference('Institution.count') do
      post api_institutions_url, params: {
        institution: {
          name: "IF",
          city: "Cidade Teste"
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "Falha no cadastro da instituicao - Falta de parametros (cidade)" do   
    assert_no_difference('Institution.count') do
      post api_institutions_url, params: {
        institution: {
          name: "Instituicao Falha",
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
end
