class SkyscannerSearchService
  include HTTParty

  def initialize(search_parameter)
    @search_parameter = search_parameter
  end

  def call
    response = search_flights
    save_results(response) if response[:success]
    response
  end

  private

  def search_flights
    # For now, still uses mock data
    # In production, this would be:
    # response = self.class.get("https://api.skyscanner.com/v1/flights",
    #   query: query_params,
    #   headers: auth_headers
    # )
    mock_api_response
  end

  def query_params
    {
      origin: @search_parameter.origin,
      destination: @search_parameter.destination,
      departure_date: @search_parameter.departure_date.iso8601
    }
  end

  def auth_headers
    {
      "Authorization" => "Bearer #{ENV['SKYSCANNER_API_KEY']}",
      "Content-Type" => "application/json"
    }
  end

  def mock_api_response
    {
      success: true,
      flights: [
        {
          origin: @search_parameter.origin,
          destination: @search_parameter.destination,
          price: 299.99,
          departure_date: @search_parameter.departure_date.to_s,
          carrier: "United Airlines"
        },
        {
          origin: @search_parameter.origin,
          destination: @search_parameter.destination,
          price: 399.99,
          departure_date: @search_parameter.departure_date.to_s,
          carrier: "Delta Airlines"
        }
      ]
    }
  end

  def save_results(api_response)
    api_response[:flights].each do |flight_data|
      Deal.create!(
        origin: flight_data[:origin],
        destination: flight_data[:destination],
        price: flight_data[:price],
        departure_date: Date.parse(flight_data[:departure_date])
      )
    end
  end
end
