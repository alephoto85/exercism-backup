class Reactor
  def self.criticality_balanced?(temperature, neutrons_emitted)
    temperature < 800 && neutrons_emitted > 500 && temperature * neutrons_emitted < 500_000
  end

  def self.reactor_efficiency(voltage, current, theoretical_max_power)
    power = ((voltage * current) / theoretical_max_power) * 100

    if power >= 80
      "green"
    elsif power > 60 && power < 80
      "orange"
    elsif power > 30 && power < 60
      "red"
    else
      "black"
    end
  end

  def self.fail_safe(temperature, neutrons_produced_per_second, threshold)
    crit = temperature * neutrons_produced_per_second
    if crit < threshold * 0.90
      "LOW"
elsif crit < threshold + (threshold * 0.10) && crit > threshold - (threshold * 0.10)
      "NORMAL"
    else
      "DANGER"
    end
  end
end
