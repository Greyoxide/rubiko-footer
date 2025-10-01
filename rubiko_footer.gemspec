require_relative "lib/rubiko_footer/version"

Gem::Specification.new do |spec|
  spec.name        = "rubiko_footer"
  spec.version     = RubikoFooter::VERSION
  spec.authors     = ["Your Name"]
  spec.email       = ["your.email@example.com"]
  spec.homepage    = "https://github.com/yourusername/rubiko_footer"
  spec.summary     = "A Rails helper for rendering Rubiko footer"
  spec.description = "Provides a rubiko_footer helper method for Rails views"
  spec.license     = "MIT"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir["{lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]

  spec.add_dependency "rails", ">= 6.0"
end
