# Geocoding API - Dart/Flutter Client

Geocoding is a forward geocoding API that turns a city, town or postcode anywhere in the world into latitude and longitude. Get the country, region, time zone, a match confidence score and ranked alternates for ambiguous names like Springfield, narrowed by country and state. Paid plans add the population, county, nearest postcode and up to 20 results.

[![pub package](https://img.shields.io/pub/v/apiverve_geocoding.svg)](https://pub.dev/packages/apiverve_geocoding)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Geocoding API](https://apiverve.com/marketplace/geocoding?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_geocoding: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_geocoding/apiverve_geocoding.dart';

void main() async {
  final client = GeocodingClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'query': 'Springfield',
      'country': 'US',
      'state': 'IL',
      'limit': 5
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Geocoding API](https://apiverve.com/marketplace/geocoding?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/geocoding](https://docs.apiverve.com/ref/geocoding?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
