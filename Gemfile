source "https://rubygems.org"

gemspec

gem "rails", ">= 4.2"
gem "rodauth-rails"

gem "rake", "~> 13.0"
gem "rodauth", ">= 2.16"

if RUBY_ENGINE == "jruby"
  gem "jdbc-sqlite3"
else
  gem "sqlite3"
end

# optional Rodauth dependencies, needed for `rake import` to load all features
gem "argon2"
gem "jwt"
gem "rotp"
gem "rqrcode"
gem "webauthn", platforms: :ruby # cbor dependency not supported on JRuby
