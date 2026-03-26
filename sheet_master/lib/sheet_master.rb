# frozen_string_literal: true

require_relative "sheet_master/version"
require_relative "sheet_master/errors"
require_relative "sheet_master/cell"
require_relative "sheet_master/row"
require_relative "sheet_master/table"

module SheetMaster
  class << self
    def read(source, **options)
      format = detect_format(source, options)
      reader_class = reader_for(format)
      reader = reader_class.new
      reader.read(source, **options)
    rescue => e
      raise ReadError, "Failed to read #{source}: #{e.message}"
    end

    def register_reader(format, klass)
      @readers ||= {}
      @readers[format.to_sym] = klass
    end

    def register_writer(format, klass)
      @writers ||= {}
      @writers[format.to_sym] = klass
    end

    private

    def detect_format(source, options)
      return options[:format].to_sym if options[:format]

      ext = File.extname(source).downcase
      case ext
      when ".csv"
        :csv
      when ".xlsx", ".xls"
        :excel
      when ".json"
        :json
      else
        :unknown
      end
    end

    def reader_for(format)
      @readers ||= {}
      @readers[format] || raise(ReadError, "No reader registered for format: #{format}")
    end
  end
end
