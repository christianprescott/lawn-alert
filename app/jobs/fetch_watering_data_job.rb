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
    logger.info "Successfully fetched #{raw_rows.length} rows of watering data:\n#{raw_rows.map { |r| r.inspect }.join("\n")}"

    # Filter for rows with 3+ columns
    filtered_rows = raw_rows.filter { |row| row.compact.size >= 3 }

    # Re-parse with headers (first row becomes headers)
    csv = CSV.parse(filtered_rows.map(&:to_csv).join, headers: true)

    # Use insert_all for bulk insert in a single statement. This avoids
    # exception when PRAGMA settings change during transaction
    records = csv.map do |row|
      created_at = Time.now
      {
        county: row['County'],
        lawn_irrigations: row['Lawn Watering Guide'],
        low_water_lawn_irrigations: row['Low Water Use Lawn Watering Guide'],
        fetched_at: fetched_at,
        created_at: created_at,
        updated_at: created_at
      }
    end
    WateringRecommendation.insert_all(records) if records.any?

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
