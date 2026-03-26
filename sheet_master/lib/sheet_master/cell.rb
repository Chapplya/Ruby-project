# frozen_string_literal: true

module SheetMaster
  class Cell
    attr_reader :value, :row, :column, :metadata

    def initialize(value, row: nil, column: nil, metadata: {})
      @value = value
      @row = row
      @column = column
      @metadata = metadata
      @errors = []
    end

    def to_s
      @value.to_s
    end

    def inspect
      "#<SheetMaster::Cell value=#{@value.inspect}>"
    end
  end
end
