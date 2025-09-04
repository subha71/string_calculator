require_relative '../lib/string_calculator'

RSpec.describe StringCalculator do
  it "returns 0 for an empty string" do
    expect(StringCalculator.new.add("")).to eq(0)
  end
  it "returns the number when string contains a single number" do
    expect(StringCalculator.new.add("1")).to eq(1)
  end
end
