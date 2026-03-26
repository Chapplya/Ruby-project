# frozen_string_literal: true

RSpec.describe SheetMaster do
  it "has a version number" do
    expect(SheetMaster::VERSION).not_to be nil
  end

  it "raises ReadError when no reader is registered for format" do
    expect { described_class.read("unknown.dat") }.to raise_error(SheetMaster::ReadError)
  end
end
