class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    if numbers.start_with?("//")
      header, rest = numbers.split("\n", 2)
      delimiter = Regexp.escape(header[2..])
      tokens = rest.split(/#{delimiter}/)
    else
      tokens = numbers.split(/,|\n/)
    end

    tokens.map(&:to_i).sum
  end
end