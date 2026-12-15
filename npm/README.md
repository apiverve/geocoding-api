# Geocoding API

Geocoding is a forward geocoding API that turns a city, town or postcode anywhere in the world into latitude and longitude. Get the country, region, time zone, a match confidence score and ranked alternates for ambiguous names like Springfield, narrowed by country and state. Paid plans add the population, county, nearest postcode and up to 20 results.

[![npm version](https://img.shields.io/npm/v/@apiverve/geocoding.svg)](https://www.npmjs.com/package/@apiverve/geocoding)

This is a JavaScript wrapper for the [Geocoding API](https://apiverve.com/marketplace/geocoding?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/geocoding
```

Using yarn:
```shell
yarn add @apiverve/geocoding
```

---

## Configuration

Before using the Geocoding API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Geocoding API documentation is found here: [https://docs.apiverve.com/ref/geocoding](https://docs.apiverve.com/ref/geocoding?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const geocodingAPI = require('@apiverve/geocoding');
const api = new geocodingAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  query: "Springfield",
  country: "US",
  state: "IL",
  limit: 5
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  query: "Springfield",
  country: "US",
  state: "IL",
  limit: 5
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  query: "Springfield",
  country: "US",
  state: "IL",
  limit: 5
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
