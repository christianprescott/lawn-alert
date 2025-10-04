class WateringRecommendationsController < ApplicationController
  def index
    @watering_recommendations = WateringRecommendation
      .where(id: WateringRecommendation.select('MAX(id)').group(:county))
      .order(county: :asc)
  end
end
