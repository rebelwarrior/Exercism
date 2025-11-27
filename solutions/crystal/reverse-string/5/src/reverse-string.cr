class ReverseString

  ## Reverses string using slice strut to reverse bytes in place 
  def self.reverse(string : String) : String 
    String.new(string.to_slice.clone.reverse!)
  end
end

## This method seems to be solution with the least memory footprint.
## It creates a clone of the slice but then it reverses it place by swapping the pointers in it. 
## A slice is a strut that's safer than a plain pointer since it is bounded. 

## Here is another method that doesn't clone but uses an array of chars so it still has that memory issue.
###    `chrs = string.chars`
###    `Slice.new(chrs.size){ |i| chrs[i]}.reverse!.to_a.join`

## There is also the built in method for reverse:
### `string.reverse`
## which is the most readable solution.