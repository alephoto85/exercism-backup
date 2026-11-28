class AssemblyLine
  CARS_PER_HOUR = 221.0
  
  def initialize(speed)
    @speed = speed
  end

  def production_rate_per_hour
    case 
      when @speed == 10
        (CARS_PER_HOUR * @speed) * 0.77
      when @speed == 9   
        (CARS_PER_HOUR * @speed) * 0.80
      when @speed >= 5 && @speed <= 8 
        (CARS_PER_HOUR * @speed) * 0.90 
      else                   
        CARS_PER_HOUR * @speed
    end
  end

  def working_items_per_minute
     (production_rate_per_hour / 60).to_i
  end
end
