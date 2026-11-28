class HighSchoolSweetheart
  def self.clean_up_name(name)
    name.gsub("-", " ").strip
  end

  def self.first_letter(name)
    # n = clean_up_name(name)
    # n[0]
    clean_up_name(name)[0]
  end

  def self.initial(name)
    first_letter(name).upcase.to_s.insert(1, ".")
  end

  def self.pair(name1, name2)
    "❤ " + initial(name1) + "  +  " + initial(name2) + " ❤"
  end
end
