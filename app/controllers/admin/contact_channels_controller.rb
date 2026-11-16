module Admin
  class ContactChannelsController < ApplicationController
    def index
      @contact_channels = ContactChannel.all
    end

    def show
      @contact_channel = ContactChannel.find(params[:id])
    end
  end
end
