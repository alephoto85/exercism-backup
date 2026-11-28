module Squares
  def self.sum_of_squares(number)
    ((number * (( number + 1) * (2 * number + 1))) / 6).to_i
  end

  def self.square_of_sum(number)
     ((number * (number + 1) / 2) ** 2).to_i
  end
  def self.difference_of_squares(number)
    square_of_sum(number) - sum_of_squares(number)
  end
end
