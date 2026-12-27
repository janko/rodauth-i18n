# frozen_string_literal: true

require "bundler/gem_tasks"
require "rake/testtask"
require "rodauth"
require "yaml"

Rake::TestTask.new(:test) do |t|
  t.libs << "test"
  t.pattern = "test/**/*_test.rb"
  t.warning = false
end

task :import do
  translations = {}
  spec = Gem::Specification.find_by_name("rodauth")

  Rodauth::Feature.prepend Module.new {
    define_method :translatable_method do |meth, value|
      super(meth, value)
      translations[meth.to_s] = value
    end

    # translatable email bodies are rendered from templates
    define_method :email do |type, subject, opts = {}|
      super(type, subject, opts)
      next unless opts[:translatable]
      body = File.read(File.join(spec.full_gem_path, "templates/#{type.to_s.tr("_", "-")}-email.str"))
      translations["#{type}_email_body"] = body.gsub('#{rodauth.account_webauthn_ids.length}', "%{authenticator_count}")
    end
  }

  features_pattern = File.join(spec.full_gem_path, "lib/rodauth/features/*.rb")
  Dir[features_pattern].each { |path| load(path) }

  # these are defined as regular methods in Rodauth, so we maintain them by hand
  require "rodauth/features/i18n"
  dynamic = Rodauth::I18n::LoginPasswordRequirementsBase
  dynamic_keys = (dynamic.instance_methods(false) + dynamic.private_instance_methods(false)).map(&:to_s)
  existing = YAML.load_file("locales/en.yml")["en"]["rodauth"]
  translations.merge!(existing.slice(*dynamic_keys))

  translation_data = { "en" => { "rodauth" => translations.sort.to_h } }
  locale_content = YAML.dump(translation_data, line_width: 1000)
  locale_content = locale_content.split("\n", 2).last # exclude "---"

  File.write("locales/en.yml", locale_content)
end
