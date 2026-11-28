module Primes
  def self.sieve(limit : Number) : Array(Int64)
    primes = Array.new(limit + 1, true)  
    primes[0] = primes[1] = false    

    (2..Math.sqrt(limit)).each do |i|
      if primes[i]
        (i * i..limit).step(i) do |j|
          primes[j] = false         
        end
      end
    end
    
  prime_numbers = Array(Int64).new()
  primes.each_with_index do |is_prime, index|
  prime_numbers.push(index) if is_prime
  end

  prime_numbers
  end
end
