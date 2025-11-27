module FlattenArray
  extend self

  def flatten(nested_array : Array)
    result = [] of Int32 | Nil 
    flatten nested_array, result
    result
  end

  def flatten(nested_array : Array, result : Array)
    nested_array.each do |x|
      flatten x, result
    end
  end

  def flatten(nil_value : Nil, result : Array)
    result 
  end
  
  def flatten(integer_value : Int32, result : Array)
    result.push integer_value
  end

end
