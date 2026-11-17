module Admin
  class AgenciesController < ApplicationController
    def index
      @agencies = Agency.all
    end

    def new
      @agency = Agency.new
      @councils = Council.all
    end

    def create
      @agency = Agency.new(agency_params)
      if @agency.save
        redirect_to admin_agencies_path, notice: "Agency created successfully"
      else
        @councils = Council.all
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @agency = Agency.find(params[:id])
      @councils = Council.all
    end

    def update
      @agency = Agency.find(params[:id])
      if @agency.update(agency_params)
        redirect_to admin_agencies_path, notice: "Agency updated successfully"
      else
        @councils = Council.all
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @agency = Agency.find(params[:id])
      @agency.destroy
      redirect_to admin_agencies_path, notice: "Agency deleted successfully"
    end

    private

    def agency_params
      params.require(:agency).permit(:name, :description, :phone, :email, :website, :council_id, :national)
    end
  end
end
