module ArmstrongNumbers
  def self.armstrong_number?(input : Number) : Bool
    
    pow = input.digits.size
    sum : Int64 = 0
    
    input.digits.map {|i| sum += i ** pow }

    input == sum ? true : false
    
  end
end
