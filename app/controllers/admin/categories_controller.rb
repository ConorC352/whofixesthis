module Admin
  class CategoriesController < ApplicationController
    def index
      @categories = ProblemCategory.all
    end

    def new
      @category = ProblemCategory.new
    end

    def create
      @category = ProblemCategory.new(category_params)
      if @category.save
        redirect_to admin_categories_path, notice: "Category created successfully"
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @category = ProblemCategory.find(params[:id])
    end

    def update
      @category = ProblemCategory.find(params[:id])
      if @category.update(category_params)
        redirect_to admin_categories_path, notice: "Category updated successfully"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @category = ProblemCategory.find(params[:id])
      @category.destroy
      redirect_to admin_categories_path, notice: "Category deleted successfully"
    end

    private

    def category_params
      params.require(:problem_category).permit(:name, :description, :emergency_phone, :emergency_guidance, :email_template)
    end
  end
end
