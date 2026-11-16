module Admin
  class CouncilsController < ApplicationController
    def index
      @councils = Council.all
    end

    def show
      @council = Council.find(params[:id])
      @agencies = @council.agencies
    end
  end
end
