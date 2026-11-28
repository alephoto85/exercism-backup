class Library
  def self.first_letter(title : String) : Char
    title[0]
  end

  def self.initials(first_name : String, last_name : String) : String
    first_letter(first_name) + "." + first_letter(last_name)
  end

  def self.decrypt_character(character : Char) : Char
    if character == 'A'
      'Z'
    elsif character == 'a'
      'z'
     else
      character.pred
     end
  end

  def self.decrypt_text(text : String) : String
    letter = 0
    de_text = ""
    while letter < text.size
      if text[letter].letter?
         de_text += decrypt_character(text[letter])
      else
         de_text += text[letter]
      end
    letter += 1
    end
    de_text
  end
end
