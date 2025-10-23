class Api::UsersController < ApplicationController
    before_action :set_user, only: [:show, :update, :destroy]
    #Get todos
    def index
        @users=User.all
        render json: @users
    end

    #Get por Id
    def show
        render json: @user
    end

    #Post 
    def create
        @user=User.new(user_params)
        if @user.save
            render json: @user, status: :created #created = 201
        else
        render json: @user.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @user.update(user_params)
        render json: @user
        else
        render json: @user.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @user.destroy
    end

    private
    def set_user
        @user = User.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def user_params
        params.require(:user).permit(
        :email,
        :password,
        :password_confirmation
        )
    end
end
