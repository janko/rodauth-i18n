require "test_helper"
require "yaml"

describe "built-in locales" do
  locales_directory = File.expand_path("../locales", __dir__)
  english = YAML.load_file("#{locales_directory}/en.yml").fetch("en").fetch("rodauth")

  Dir["#{locales_directory}/*.yml"].sort.each do |path|
    locale = File.basename(path, ".yml")
    translations = YAML.load_file(path).fetch(locale).fetch("rodauth")

    it "has the same keys in #{locale} as in English" do
      assert_empty english.keys - translations.keys, "missing translations"
      assert_empty translations.keys - english.keys, "unknown translations"
    end

    it "has valid translations in #{locale}" do
      translations.slice(*english.keys).each do |key, value|
        assert_kind_of String, value, key
        assert_equal english[key].empty?, value.empty?, key
        # locales may leave out variables, but unknown ones raise an error
        assert_empty value.scan(/%\{\w+\}/) - english[key].scan(/%\{\w+\}/), key
        assert_equal english[key].scan(/<[^>]+>/), value.scan(/<[^>]+>/), key
      end
    end
  end
end
