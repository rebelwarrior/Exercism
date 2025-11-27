class ETL
  def self.transform(input : Hash(String, Array(String)) ) : Hash(String, Int32)
    output = Hash(String, Int32).new
    input.each do | num, arr |
      arr.each do | letter |
        output[letter.downcase] = num.to_i32
      end
    end
    output
  end
end