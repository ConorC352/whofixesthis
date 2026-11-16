class ProblemsController < ApplicationController
  def index
    @categories = ProblemCategory.all
    @selected_category = params[:category_id]
    
    if @selected_category.present?
      @agencies = Agency.joins(:problem_categories)
                        .where(problem_categories: { id: @selected_category })
                        .distinct
    else
      @agencies = []
    end
  end

  def show
    @category = ProblemCategory.find(params[:id])
    @agencies = @category.agencies
  end
end
