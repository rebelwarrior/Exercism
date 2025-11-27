module FlattenArray
  extend self

  def flatten(nested_array)
    # # Using Crystal built-ins:
    # nested_array.flatten.compact

    # # Implementing Compact
    # compact_array(nested_array.flatten)

    # # How do you get a type when you don't know?
    # Here I know the types.

    denested_array = flatten_(nested_array)
    # compact_array(denested_array)
  end

  def compact_array(flat_array)
    flat_array.reject do |x|
      x.nil?
    end
  end

  def flatten_(nested_array : Array)
    result = [] of Int32 | Nil 
    flatten_ nested_array, result
    result
  end

  def flatten_(nested_array : Array, result)
    nested_array.each do |x|
      flatten_ x, result
    end
  end

  def flatten_(other : Int32 | Nil, result)
    case other
    when Nil 
      result 
    else
      result.push other
    end
  end
  
end
