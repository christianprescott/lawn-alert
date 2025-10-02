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
        @watering_recommendations << rec
        prev_irrigations = rec.lawn_irrigations
      end
    end

    # Prepare chart data
    @chart_data = all_recommendations.map do |rec|
      {
        fetched_at: rec.fetched_at.iso8601,
        lawn_irrigations: rec.lawn_irrigations
      }
    end
  end
end
