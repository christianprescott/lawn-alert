class CreateWateringRecommendations < ActiveRecord::Migration[7.2]
  def change
    create_table :watering_recommendations do |t|
      t.string :county
      t.integer :lawn_irrigations
      t.integer :low_water_lawn_irrigations
      t.datetime :fetched_at

      t.timestamps
    end
  end
end
