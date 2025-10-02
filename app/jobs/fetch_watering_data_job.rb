require "httparty"
require "csv"

class FetchWateringDataJob < ApplicationJob
  queue_as :default

  GOOGLE_SHEET_ID = "1zuDDgkmWXHZ8H2gc3iW240930zOgRdoBvBEWsbJydhQ"
  GOOGLE_SHEET_GID = "0"

  def perform
    logger.info "Fetching watering data from Google Sheets..."

    # Fetch the CSV data from Google Sheets
    csv_data = fetch_csv_data
    fetched_at = Time.now

    # Parse CSV without headers first to filter rows
    raw_rows = CSV.parse(csv_data)

    # Filter for rows with 3+ columns
    filtered_rows = raw_rows.filter { |row| row.compact.size >= 3 }

    # Re-parse with headers (first row becomes headers)
    csv = CSV.parse(filtered_rows.map(&:to_csv).join, headers: true)

    # Log the parsed data
    logger.info "Successfully fetched #{csv.length} rows of watering data"
    WateringRecommendation.transaction do
      csv.each do |row|
        logger.info "County: #{row['County']}, Irrigations: #{row.to_h.except('County').inspect}"
        WateringRecommendation.create!(
          county: row['County'],
          lawn_irrigations: row['Lawn Watering Guide'],
          low_water_lawn_irrigations: row['Low Water Use Lawn Watering Guide'],
          fetched_at: fetched_at,
        )
      end
    end

    # TODO: Compare each county's irrigation count to the last fetch
    # TODO: Send emails to subscribed users when their county's data changes
  end

  private

  def fetch_csv_data
    # Google Sheets CSV export URL format
    url = "https://docs.google.com/spreadsheets/d/#{GOOGLE_SHEET_ID}/export?format=csv&gid=#{GOOGLE_SHEET_GID}"

    response = HTTParty.get(url, follow_redirects: true)

    unless response.success?
      raise "Failed to fetch watering data: #{response.code} #{response.message}"
    end

    response.body
  end
end
