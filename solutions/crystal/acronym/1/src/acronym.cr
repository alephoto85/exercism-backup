module Acronym
  def self.abbreviate(phrase : String) : String
    new_phrase : String = ""
    phrase.split(/[ .,\/#!$%\^&\*;:{}=\-_`~()]+/).map {|s| new_phrase += s[0].upcase }
    new_phrase
  end
end
