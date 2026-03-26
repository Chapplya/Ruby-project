# frozen_string_literal: true

module SheetMaster
  class Row
    include Enumerable

    attr_reader :cells, :table, :index

    def initialize(cells, table: nil, index: nil)
      @cells = cells.map { |c| c.is_a?(Cell) ? c : Cell.new(c) }
      @table = table
      @index = index
    end

    def [](key)
      if key.is_a?(Integer)
        @cells[key]
      elsif key.is_a?(String) && @table
        col_index = @table.headers.index(key)
        @cells[col_index] if col_index
      end
    end

    def []=(key, value)
      if key.is_a?(Integer)
        @cells[key] = Cell.new(value)
      elsif key.is_a?(String) && @table
        col_index = @table.headers.index(key)
        @cells[col_index] = Cell.new(value) if col_index
      end
    end

    def to_h
      return {} unless @table

      @table.headers.each_with_index.each_with_object({}) do |(header, idx), hash|
        hash[header] = @cells[idx]&.value
      end
    end

    def to_array
      @cells.map(&:value)
    end

    def each(&block)
      @cells.each(&block)
    end
  end
end
