module Strain 
  def keep(&block)
    self.each_with_index do |x, i|
      unless yield(x)
        self.delete_at(i)
      end
    end
    self 
  end

  def discard(&block)
    to_delete = [] of Int32 
    self.each_with_index do |x, i|
      if yield(x)
        to_delete.push(i)
      end
    end
    to_delete.reverse!.each do |i|
      self.delete_at(i)
    end
    self 
  end
end

class Array 
  include Strain 
end 

