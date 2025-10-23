class Api::PersonsController < ApplicationController
    before_action :set_person, only: [:show, :update, :destroy]
    #Get todos
    def index
        @persons=Person.all
        render json: @persons
    end

    #Get por Id
    def show
        render json: @person
    end

    #Post 
    def create
        @person=Person.new(person_params)
        if @person.save
            render json: @person, status: :created #created = 201
        else
        render json: @person.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @person.update(person_params)
        render json: @person
        else
        render json: @person.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @person.destroy
    end

    private
    def set_person
        @person = Person.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def person_params
        params.require(:person).permit(
        :name, 
        :birth_date
        )
    end
end
