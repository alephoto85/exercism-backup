module KitchenCalculator
  def self.get_volume(volume_pair)
    volume_pair[1]
  end

  def self.to_milliliter(volume_pair)
    value = 0
    case volume_pair[0]
      when :cup         then value = volume_pair[1] * 240
      when :fluid_ounce then value = volume_pair[1] * 30
      when :teaspoon    then value = volume_pair[1] * 5
      when :tablespoon  then value = volume_pair[1] * 15
      else                   value = volume_pair[1]
    end
    {:milliliter, value}
  end

  def self.from_milliliter(volume_pair, unit)
    value = 0
    case unit
      when :cup         then value = volume_pair[1] / 240
      when :fluid_ounce then value = volume_pair[1] / 30
      when :teaspoon    then value = volume_pair[1] / 5
      when :tablespoon  then value = volume_pair[1] / 15
      else                   value = volume_pair[1]
    end
  {unit, value}
  end

  def self.convert(volume_pair, unit)
    milliliters = to_milliliter(volume_pair)
    from_milliliter(milliliters, unit)
  end
end
