class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    ints = tokenize(numbers).map(&:to_i)
    check_negatives!(ints)
    ints.sum
  end

  private

  def tokenize(numbers)
    if numbers.start_with?("//")
      header, rest = numbers.split("\n", 2)
      delimiter = Regexp.escape(header[2..])
      rest.split(/#{delimiter}/)
    else
      numbers.split(/,|\n/)
    end
  end

  def check_negatives!(ints)
    negatives = ints.select { |n| n < 0 }
    return if negatives.empty?
    raise ArgumentError, "Negative numbers not allowed: #{negatives.join(' ')}"
  end
end
