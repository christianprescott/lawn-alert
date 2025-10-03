class CountiesController < ApplicationController
  def show
    @county = params[:id]
    all_recommendations = WateringRecommendation
      .where(county: @county)
      .order(:fetched_at)

    # Filter to only show records where lawn_irrigations changed (first occurrence)
    @watering_recommendations = []
    prev_irrigations = nil

    all_recommendations.each do |rec|
      if prev_irrigations.nil? || rec.lawn_irrigations != prev_irrigations
        @watering_recommendations.unshift rec
        prev_irrigations = rec.lawn_irrigations
      end
    end
  end
end
