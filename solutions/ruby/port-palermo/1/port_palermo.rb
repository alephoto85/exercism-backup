module Port
  IDENTIFIER = :PALE

  def self.get_identifier(city)
    city[0..3].to_sym.upcase
  end

  def self.get_terminal(ship_identifier)
    ship_identifier.to_s.start_with?("OIL", "GAS") ? :A : :B
  end
end
