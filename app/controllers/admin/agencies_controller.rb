module Admin
  class AgenciesController < ApplicationController
    def index
      @agencies = Agency.search(params[:q]).includes(:council, :problem_categories).order(:name)
      @agencies = @agencies.needs_verification if params[:needs_verification] == "1"
      @agencies = @agencies.links_needing_attention if params[:link_issue] == "1"
    end

    def new
      @agency = Agency.new
      @councils = Council.all.order(:name)
      @categories = ProblemCategory.all.order(:name)
    end

    def create
      @agency = Agency.new(agency_params)
      if @agency.save
        sync_categories(@agency)
        redirect_to admin_agencies_path, notice: "Agency created successfully"
      else
        @councils = Council.all.order(:name)
        @categories = ProblemCategory.all.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @agency = Agency.find(params[:id])
      @councils = Council.all.order(:name)
      @categories = ProblemCategory.all.order(:name)
    end

    def update
      @agency = Agency.find(params[:id])
      if @agency.update(agency_params)
        sync_categories(@agency)
        redirect_to admin_agencies_path, notice: "Agency updated successfully"
      else
        @councils = Council.all.order(:name)
        @categories = ProblemCategory.all.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @agency = Agency.find(params[:id])
      @agency.destroy
      redirect_to admin_agencies_path, notice: "Agency deleted successfully"
    end

    def toggle_link_ignore
      @agency = Agency.find(params[:id])
      if @agency.link_ignored?
        @agency.update!(link_ignored_at: nil)
        notice = "Link warning is active again"
      else
        @agency.update!(link_ignored_at: Time.current)
        notice = "Link warning ignored"
      end
      redirect_back fallback_location: admin_agencies_path, notice: notice
    end

    private

    def agency_params
      params.require(:agency).permit(:name, :description, :phone, :email, :website, :twitter_url, :bluesky_url, :council_id, :national, :source_url, :last_verified_at)
    end

    def sync_categories(agency)
      selected_ids = (params[:category_ids] || []).map(&:to_i).select(&:positive?)
      agency.agency_category_mappings.destroy_all
      selected_ids.each do |cat_id|
        agency.agency_category_mappings.create!(problem_category_id: cat_id)
      end
    end
  end
end
