class Api::ArticlesController < ApplicationController
    before_action :set_article, only: [:show, :update, :destroy]
    #Get todos
    def index
        @articles=Article.all
        render json: @articles
    end

    #Get por Id
    def show
        render json: @article
    end

    #Post 
    def create
        @article=Article.new(article_params)
        if @article.save
            render json: @article, status: :created #created = 201
        else
            render json: @article.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @article.update(article_params)
            render json: @article
        else
            render json: @article.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @article.destroy
    end

    private
    def set_article
        @article = Article.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def article_params
        params.require(:article).permit(
        :title, 
        :description, 
        :status, 
        :author_id,    
        :user_id,      
        :doi
        )
    end
end
