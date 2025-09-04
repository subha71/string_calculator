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

    ints = tokens.map(&:to_i)
    negatives = ints.select { |n| n < 0 }
    raise ArgumentError, "Negative numbers not allowed: #{negatives.join(' ')}" if negatives.any?
    ints.sum
  end
end