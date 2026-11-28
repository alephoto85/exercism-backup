module Blackjack
  def self.parse_card(card)
    case card
      when "ace"                          then 11
      when "ten", "jack", "queen", "king" then 10
      when "one"                          then 1
      when "two"                          then 2
      when "three"                        then 3
      when "four"                         then 4
      when "five"                         then 5
      when "six"                          then 6
      when "seven"                        then 7
      when "eight"                        then 8
      when "nine"                         then 9
      else                                     0
    end
  end

  def self.card_range(card1, card2)
    case parse_card(card1) + parse_card(card2)
      when 4..11  then "low"
      when 12..16 then "mid"
      when 17..20 then "high"
      when 21     then "blackjack" 
    end
  end

  def self.first_turn(card1, card2, dealer_card)
    case
      when card1 == "ace" && card2 == "ace" then "P"
      when card_range(card1, card2) == "blackjack"
        if parse_card(dealer_card) < 10
          "W"
        else
          "S"
        end
      when (parse_card(card1) + parse_card(card2)).in?(17..20) 
        "S"
      when (parse_card(card1) + parse_card(card2)).in?(12..16)
        if parse_card(dealer_card) >= 7
          "H"
        else
          "S"  
        end
      when parse_card(dealer_card) <= 11
        "H"
      end
    end
  end