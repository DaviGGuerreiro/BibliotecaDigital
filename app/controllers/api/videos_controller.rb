class Api::VideosController < ApplicationController
    before_action :set_video, only: [:show, :update, :destroy]
    #Get todos
    def index
        @videos=Video.all
        render json: @videos
    end

    #Get por Id
    def show
        render json: @video
    end

    #Post 
    def create
        @video=Video.new(video_params)
        if @video.save
            render json: @video, status: :created #created = 201
        else
        render json: @video.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @video.update(video_params)
        render json: @video
        else
        render json: @video.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @video.destroy
    end

    private
    def set_video
        @video = Video.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def video_params
        params.require(:video).permit(
        :title, 
        :description, 
        :status, 
        :author_id,    
        :user_id,      
        :isbn,       
        :duration
        )
    end
end
