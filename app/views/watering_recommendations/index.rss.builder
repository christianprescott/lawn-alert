xml.instruct! :xml, version: "1.0"
xml.rss version: "2.0" do
  xml.channel do
    xml.title "Utah Lawn Watering Guide"
    xml.description "Weekly lawn watering recommendations for Utah counties"
    xml.link root_url

    @watering_recommendations.each do |recommendation|
      xml.item do
        xml.title "#{recommendation.county} County: #{recommendation.lawn_irrigations} irrigations"
        xml.description "#{recommendation.county} County recommends #{recommendation.lawn_irrigations} lawn irrigations per week"
        xml.pubDate recommendation.fetched_at.to_fs(:rfc822)
        xml.link county_url(recommendation.county)
        xml.guid county_url(recommendation.county), isPermaLink: true
      end
    end
  end
end
