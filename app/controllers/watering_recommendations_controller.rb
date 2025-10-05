class WateringRecommendationsController < ApplicationController
  def index
    @watering_recommendations = WateringRecommendation
      .where(id: WateringRecommendation.select('MAX(id)').group(:county))
      .order(county: :asc)

    respond_to do |format|
      format.html
      format.rss { render layout: false }
    end
  end
end
