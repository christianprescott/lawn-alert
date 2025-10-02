class CountiesController < ApplicationController
  def show
    @county = params[:id]
    @watering_recommendations = WateringRecommendation
      .where(county: @county)
      .order(fetched_at: :desc)
  end
end
