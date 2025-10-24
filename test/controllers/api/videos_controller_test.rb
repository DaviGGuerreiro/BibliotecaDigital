require "test_helper"

class Api::VideosControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "Video criado com Sucesso" do
    author = authors(:one)
    user = users(:one)     
    assert_difference('Video.count', 1) do
      post api_videos_url, params: {
        video: {
          title: "Video de Teste",
          status: "publicado",
          author_id: author.id, 
          user_id: user.id,  
          duration: 120   
        }
      }, as: :json
    end
    assert_response :created
  end
  test "Falha ao criar video - duracao e um numero nao inteiro" do
    author = authors(:one)
    user = users(:one)     
    assert_no_difference('Video.count') do
      post api_videos_url, params: {
        video: {
          title: "Video de Teste",
          status: "rascunho",
          author_id: author.id, 
          user_id: user.id,     
          duration: 10.3 
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "Falha ao criar video - autor inexistente" do
    #author = authors(:one)
    user = users(:one)     
    assert_no_difference('Video.count') do
      post api_videos_url, params: {
        video: {
          title: "Livro de Teste",
          status: "rascunho",
          #author_id: author.id, 
          user_id: user.id,
          duration: 100
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
end
