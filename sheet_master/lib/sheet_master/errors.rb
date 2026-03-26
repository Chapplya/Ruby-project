# frozen_string_literal: true

module SheetMaster
  class Error < StandardError; end
  class ReadError < Error; end
  class WriteError < Error; end
  class ValidationError < Error; end
  class TransformationError < Error; end
end
