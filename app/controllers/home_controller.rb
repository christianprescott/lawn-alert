class HomeController < ApplicationController
  def index
    @watering_recommendations = WateringRecommendation.all.order(fetched_at: :desc, county: :asc)
  end
end
