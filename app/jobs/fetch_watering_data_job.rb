class FetchWateringDataJob < ApplicationJob
  queue_as :default

  def perform
    # TODO: Fetch watering data from Google Sheets
    # URL: https://docs.google.com/spreadsheets/d/1zuDDgkmWXHZ8H2gc3iW240930zOgRdoBvBEWsbJydhQ/edit?gid=0#gid=0
    # This job should:
    # 1. Fetch the current watering data
    # 2. Compare each county's irrigation count to the last fetch
    # 3. Send emails to subscribed users when their county's data changes
  end
end
