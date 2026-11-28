module SpellboundSteel
  def self.find_card?(cards, card)
    cards.includes?(card) ? cards.index(card) : nil
  end

  def self.capitalize_names(characters)
    characters.map { |s| s.capitalize }
  end

  def self.calculate_power_level(cards)
   cards.sum { |c| case c
                  when "Warrior"         then 10
                  when "Mage"            then 20
                  when "Rogue"           then 30
                  when "Fireball"        then 15
                  when "Ice Storm"       then 25
                  when "Lightning Bolt"  then 35
                  else                         0
                end
              }
  end

  def self.decode_characters(character)
   character.chars.each_slice(2).map(&.first).join
  end
end