require "rest-client"
require "json"

class GetGoogleCoffeeListService
  def initialize(latitude, longitude)
    @latitude = latitude
    @longitude = longitude
  end

  def call
    begin
      base_url = "https://maps.googleapis.com/maps/api/place/textsearch/json?query=coffee+shops&location=#{@latitude},#{@longitude}&radius=5000&key=#{Rails.application.credentials.dig(:google_places_api_key)}"
      response = RestClient.get(base_url)
      JSON.parse(response.body)["results"]
    rescue
      rescure RestClient::ExceptionWithResponse
    end
  end
end
