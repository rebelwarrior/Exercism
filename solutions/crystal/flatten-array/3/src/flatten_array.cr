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

  def flatten_(nested_array : Array, result : Array)
    nested_array.each do |x|
      flatten_ x, result
    end
  end

  def flatten_(nil_value : Nil, result : Array)
    result 
  end
  
  def flatten_(integer_value : Int32, result : Array)
    result.push integer_value
  end

end
