class Api::InstitutionsController < ApplicationController
    before_action :set_institution, only: [:show, :update, :destroy]
    #Get todos
    def index
        @institutions=Institution.all
        render json: @institutions
    end

    #Get por Id
    def show
        render json: @institution
    end

    #Post 
    def create
        @institution=Institution.new(institution_params)
        if @institution.save
            render json: @institution, status: :created #created = 201
        else
            render json: @institution.errors, status: :unprocessable_entity #unprocessable_entity = 422
        end
    end

    #Put
    def update
        if @institution.update(institution_params)
            render json: @institution
        else
            render json: @institution.errors, status: :unprocessable_entity
        end
    end

    #Delete
    def destroy
        @institution.destroy
    end

    private
    def set_institution
        @institution = Institution.find(params[:id]) #metodo suporte utilizado nas requesições de busca por id
    end

    #definição dos parametros para requesições com um body (Put e Post)
    def institution_params
        params.require(:institution).permit(
        :name, 
        :city
        )
    end
end
