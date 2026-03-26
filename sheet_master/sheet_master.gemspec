# frozen_string_literal: true

require_relative "lib/sheet_master/version"

Gem::Specification.new do |spec|
  spec.name = "sheet_master"
  spec.version = SheetMaster::VERSION
  spec.authors = ["denis"]
  spec.email = ["den12262@mail.ru"]

  spec.summary = "Ruby gem for working with tabular data"
  spec.description = spec.summary
  spec.homepage = "https://example.com/sheet_master"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"
  spec.metadata["homepage_uri"] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rspec spec/])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Runtime dependencies (none for now).

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html

  spec.add_development_dependency "rake", "= 13.0.6"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rubocop", "= 0.87.0"
  spec.add_development_dependency "rubocop-rspec", "= 1.43.2"
  # RuboCop 0.87+ разрешает `parser >= 2.7`, поэтому без пиннинга bundler
  # тянет новые `parser`, которые требуют native-extensions.
  spec.add_development_dependency "parser", ">= 2.7.1.5", "< 3.0"
end
