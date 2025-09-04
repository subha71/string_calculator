class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?
    numbers.to_i if numbers =~ /^\d+$/
    numbers.split(/,|\n/).map(&:to_i).sum
  end
end