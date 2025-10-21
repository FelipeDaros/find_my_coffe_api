require "rest-client"
require "json"

class GetGoogleCoffeeListService
  def initialize(latitude, longitude)
    @latitude = latitude
    @longitude = longitude
  end

  def call
    begin
      base_url = "https://maps.googleapis.com/maps/api/place/details/json?place_id=#{@google_place_id}&key=#{Rails.application.credentials.dig(:google_places_api_key)}"
      response = RestClient.get(base_url)
      JSON.parse(response.body)["result"]
    rescue RestClient::ExceptionWithResponse => e
      Rails.logger.error("Google Places API error: #{e.response}")
      []
    end
  end
end
