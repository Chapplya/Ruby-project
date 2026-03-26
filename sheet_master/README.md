# SheetMaster

`sheet_master` — Ruby gem for working with tabular data.

Welcome to your new gem! In this directory, you'll find the files you need to be able to package up your Ruby library into a gem. Put your Ruby code in the file `lib/sheet_master`. To experiment with that code, run `bin/console` for an interactive prompt.

## Installation

Add this line to your application's Gemfile:

```ruby
gem "sheet_master"
```

Then run:

```bash
bundle install
```

## Usage
`SheetMaster.read` requires a reader to be registered for the detected format.

```ruby
class DummyReader
  def read(_source, **_options)
    SheetMaster::Table.new(headers: ["name"], rows: [["Denis"]])
  end
end

SheetMaster.register_reader(:csv, DummyReader)

table = SheetMaster.read("data.csv", format: :csv)
puts table["name"][0].value
```

## Development
From the `sheet_master` directory:

```bash
bundle install
bundle exec rake spec
bundle exec rubocop
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/sheet_master. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/sheet_master/blob/master/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the SheetMaster project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/sheet_master/blob/master/CODE_OF_CONDUCT.md).
