class ArgumentError < Exception
end


class Hamming
  def self.compute(a,b): Int
    raise ArgumentError.new unless a.size == b.size
    if a.size == 0 || a == b
      0
    else
      strand1 = a.split(//)
      p strand1
      strand2 = b.split(//)
      p strand2
      # This produces a weird result. 
      mesh_hash = Hash.zip(strand1, strand2)
      p mesh_hash
      mesh_hash.reject{ |k, v| k == v }.size
    end
  end
end