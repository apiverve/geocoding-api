# Geocoding API - Ruby Gem

Geocoding is a forward geocoding API that turns a city, town or postcode anywhere in the world into latitude and longitude. Get the country, region, time zone, a match confidence score and ranked alternates for ambiguous names like Springfield, narrowed by country and state. Paid plans add the population, county, nearest postcode and up to 20 results.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_geocoding'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_geocoding
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_geocoding'

# Initialize the client
client = APIVerve::Geocoding::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  query: "Springfield",
  country: "US",
  state: "IL",
  limit: 5
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ query: "Springfield", country: "US", state: "IL", limit: 5 })
  puts response["data"]
rescue APIVerve::Geocoding::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Geocoding::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Geocoding::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Springfield",
    "name": "Springfield",
    "matchLevel": "place",
    "confidence": 1,
    "latitude": 39.8017,
    "longitude": -89.6437,
    "placeType": "city",
    "countryCode": "US",
    "country": "United States",
    "state": "Illinois",
    "stateCode": "IL",
    "county": "Sangamon County",
    "postcode": "62705",
    "population": 114394,
    "timezone": "America/Chicago",
    "matches": 1,
    "alternates": []
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/geocoding?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/geocoding?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/geocoding?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
