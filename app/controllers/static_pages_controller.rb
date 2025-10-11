class StaticPagesController < ApplicationController
  def home
    client = Pexels::Client.new(Rails.application.credentials.pexel[:api_key])
    
    if params[:collection_id].present?
      @photos = client.collections[params[:collection_id]].media
      
    end
  end
end
