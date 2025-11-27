module PhoneNumber
  def self.clean(phrase : String) : String
    nums = phrase.scan(/[0-9]*/).map(&.[0]).join
    if nums.size == 11 && nums[0] == '1'
      nums = nums[1..]
    end
    if nums.size != 10 ||
       nums[0] == '0' || nums[0] == '1' ||
       nums[3] == '0' || nums[3] == '1'
      raise ArgumentError.new
    end
    nums
  end
end
