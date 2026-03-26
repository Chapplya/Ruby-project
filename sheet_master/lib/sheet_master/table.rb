# frozen_string_literal: true

module SheetMaster
  class Table
    include Enumerable

    attr_reader :headers, :rows, :metadata, :validators, :transformers

    def initialize(headers: [], rows: [], metadata: {})
      @headers = headers
      @rows = rows.map.with_index { |row, i| Row.new(row, table: self, index: i) }
      @metadata = metadata
      @validators = []
      @transformers = []
    end

    def [](key)
      if key.is_a?(Integer)
        @rows[key]
      elsif key.is_a?(String)
        column(key)
      end
    end

    def column(name)
      index = @headers.index(name)
      return nil unless index

      @rows.map { |row| row[index] }
    end

    def add_row(data)
      if data.is_a?(Hash)
        row_data = @headers.map { |h| data[h] }
        @rows << Row.new(row_data, table: self, index: @rows.size)
      else
        @rows << Row.new(data, table: self, index: @rows.size)
      end
      self
    end

    def add_column(name, default: nil)
      @headers << name
      @rows.each do |row|
        row.cells << Cell.new(default)
      end
      self
    end

    def remove_column(name)
      index = @headers.index(name)
      return self unless index

      @headers.delete_at(index)
      @rows.each { |row| row.cells.delete_at(index) }
      self
    end

    def width
      @headers.size
    end

    def height
      @rows.size
    end

    def each(&block)
      @rows.each(&block)
    end

    def inspect
      "#<SheetMaster::Table headers=#{@headers.inspect} rows=#{@rows.size}>"
    end
  end
end
