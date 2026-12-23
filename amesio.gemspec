# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "amesio"
  spec.version       = "1.0.8"
  spec.authors       = ["Amesio"]
  spec.email         = ["support+open-source@amesio.com"]

  spec.summary       = "Ruby SDK for the Amesio API"
  spec.description   = "Ruby SDK for the Amesio public API"
  spec.homepage      = "https://amesio.com/business/docs/sdks/ruby"
  spec.license       = "Apache-2.0"
  spec.metadata      = {
    "homepage_uri" => "https://amesio.com/business/docs/sdks/ruby",
    "documentation_uri" => "https://amesio.com/business/docs/sdks/ruby",
    "source_code_uri" => "https://github.com/amesio/amesio-ruby",
    "bug_tracker_uri" => "https://github.com/amesio/amesio-ruby/issues",
  }

  spec.required_ruby_version = ">= 3.3.0"

  spec.files = Dir["lib/**/*.rb", "LICENSE", "README.md"]
  spec.require_paths = ["lib"]
end
