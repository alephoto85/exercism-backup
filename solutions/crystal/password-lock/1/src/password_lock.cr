class PasswordLock
  
  def initialize(@password : (String | Int32 | Float64 | Nil)) end  
  def encrypt() @password = encrypt(@password) end
  
  def encrypt(pass) 
    case pass
      when Int32   then pass = (pass.as(Int32) / 2).round
      when String  then pass = pass.as(String).reverse
      when Float64 then pass = pass.as(Float64) * 4
    end
  end
  def unlock?(pass)
      encrypt(pass) == @password ? "Unlocked" : nil
  end
end