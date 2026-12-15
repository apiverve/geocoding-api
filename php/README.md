# Geocoding API - PHP Package

Geocoding is a forward geocoding API that turns a city, town or postcode anywhere in the world into latitude and longitude. Get the country, region, time zone, a match confidence score and ranked alternates for ambiguous names like Springfield, narrowed by country and state. Paid plans add the population, county, nearest postcode and up to 20 results.

## Installation

Install via Composer:

```bash
composer require apiverve/geocoding
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Geocoding\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'query' => 'Springfield',
    'country' => 'US',
    'state' => 'IL',
    'limit' => 5
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Geocoding\Client;
use APIVerve\Geocoding\Exceptions\APIException;
use APIVerve\Geocoding\Exceptions\ValidationException;

try {
    $response = $client->execute(['query' => 'Springfield', 'country' => 'US', 'state' => 'IL', 'limit' => 5]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/geocoding?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/geocoding?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/geocoding?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
