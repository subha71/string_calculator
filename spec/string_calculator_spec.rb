require_relative '../lib/string_calculator'

RSpec.describe StringCalculator do
  it "returns 0 for an empty string" do
    expect(StringCalculator.new.add("")).to eq(0)
  end
  it "returns the number when string contains a single number" do
    expect(StringCalculator.new.add("1")).to eq(1)
  end
  it "sums two comma separated numbers" do
    expect(StringCalculator.new.add("1,2")).to eq(3)
  end
  it "sums multiple comma-separated numbers" do
    expect(StringCalculator.new.add("1,2,3,4")).to eq(10)
  end
  it "supports newlines as delimiters" do
    expect(StringCalculator.new.add("1\n2,3")).to eq(6)
  end
  it "supports custom delimiter declared in the header" do
    expect(StringCalculator.new.add("//;\n1;2")).to eq(3)
  end
  it "raises error listing all negative numbers" do
    expect { StringCalculator.new.add("1,-2,3,-4") }
      .to raise_error(ArgumentError, "Negative numbers not allowed: -2 -4")
  end
end
