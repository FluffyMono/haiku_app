source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.3.5"

gem "rails", "7.2.1"
gem "sprockets-rails"
gem "pg"
gem "devise"
gem "puma"
gem "jsbundling-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "cssbundling-rails"
gem "jbuilder"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "bootsnap", require: false
gem "image_processing"
gem "haml-rails"
gem "html2haml"
gem "pagy"
gem "faker"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :production do
  gem "aws-sdk-s3", "~> 1.167", :require => false
end
gem "dockerfile-rails", ">= 1.6", :group => :development
