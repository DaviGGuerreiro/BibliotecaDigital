class Api::BooksController < ApplicationController
    before_action :set_book, only: [:show, :update, :destroy]
    #Get todos
    def index
        @books=Book.all
        render json: @books
    end

    #Get por Id
    def show
        render json: @book
    end

    #Post 
    def create
        @book=Book.new(book_params)
        if @book.save
            render json: @book, status: :created #created = 201
        else
        render json: @book.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @book.update(book_params)
        render json: @book
        else
        render json: @book.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @book.destroy
    end

    private
    def set_book
        @book = Book.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def book_params
        params.require(:book).permit(
        :title, 
        :description, 
        :status, 
        :author_id,    
        :user_id,      
        :isbn,       
        :page_count 
        )
    end
end
