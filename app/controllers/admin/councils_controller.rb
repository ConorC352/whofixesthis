module Admin
  class CouncilsController < ApplicationController
    def index
      @councils = Council.all.order(:name)
    end

    def show
      @council = Council.find(params[:id])
      @agencies = @council.agencies
    end

    def new
      @council = Council.new
    end

    def create
      @council = Council.new(council_params)
      if @council.save
        redirect_to admin_councils_path, notice: "Council created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @council = Council.find(params[:id])
    end

    def update
      @council = Council.find(params[:id])
      if @council.update(council_params)
        redirect_to admin_councils_path, notice: "Council updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @council = Council.find(params[:id])
      @council.destroy
      redirect_to admin_councils_path, notice: "Council deleted successfully"
    end

    private

    def council_params
      params.require(:council).permit(:name, :county, :website)
    end
  end
end
