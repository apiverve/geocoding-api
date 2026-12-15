# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_geocoding"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Geocoding API - Ruby Client"
  spec.description   = "Geocoding is a forward geocoding API that turns a city, town or postcode anywhere in the world into latitude and longitude. Get the country, region, time zone, a match confidence score and ranked alternates for ambiguous names like Springfield, narrowed by country and state. Paid plans add the population, county, nearest postcode and up to 20 results."
  spec.homepage      = "https://apiverve.com/marketplace/geocoding?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/geocoding-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/geocoding"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
