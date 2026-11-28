class InvalidCowsError < Exception
  getter number_of_cows : Int32

  def initialize(@number_of_cows : Int32, custom_message : String)
    @message = "#{@number_of_cows} cows are invalid: #{custom_message}"
  end
end

module TheFarm
  def self.divide_food(food : FodderCalculator, number_of_cows : Int32) : Float64
    fodder_amount = food.fodder_amount!
    fattening_factor = food.fattening_factor!
    (fodder_amount * fattening_factor).to_f64 / number_of_cows.to_f64
  rescue
    0.0
  end

  def self.validate_input_and_divide_food(food : FodderCalculator, number_of_cows : Int32) : Float64
    if number_of_cows > 0
      divide_food(food, number_of_cows)
    else
      raise Exception.new("Number of cows must be greater than 0")
    end
  end

  def self.validate_number_of_cows(number_of_cows : Int32) : Nil
    if number_of_cows < 0
      raise InvalidCowsError.new(number_of_cows, "there are no negative cows")
    elsif number_of_cows == 0
      raise InvalidCowsError.new(number_of_cows, "no cows don't need food")
    else
      nil
    end
  end
end