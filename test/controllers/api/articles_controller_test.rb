require "test_helper"

class Api::ArticlesControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "Livro criado com Sucesso" do
    author = authors(:one)
    user = users(:one)     
    assert_difference('Book.count', 1) do
      post api_books_url, params: {
        book: {
          title: "Livro de Teste",
          isbn: "1234567890123",
          pages: 100,
          status: "rascunho",
          author_id: author.id, 
          user_id: user.id        
        }
      }, as: :json
    end
    assert_response :created
  end
  test "Falha ao criar livro - ISBN com formato errado (diferente de 13 numeros)" do
    author = authors(:one)
    user = users(:one)     
    assert_no_difference('Book.count') do
      post api_books_url, params: {
        book: {
          title: "Livro de Teste",
          isbn: "12345678901235",
          pages: 100,
          status: "rascunho",
          author_id: author.id, 
          user_id: user.id        
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
  test "Falha ao criar livro - ISBN ja cadastrado" do
    author = authors(:one)
    user = users(:one)     
    assert_no_difference('Book.count') do
      post api_books_url, params: {
        book: {
          title: "Livro de Teste",
          isbn: materials(:one).isbn, #ISBN de livro ja cadastrado
          pages: 100,
          status: "rascunho",
          author_id: author.id, 
          user_id: user.id        
        }
      }, as: :json
    end
    assert_response :unprocessable_entity
  end
end
