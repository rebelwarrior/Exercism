class Node
  getter value : Int32 
  getter left : (Node | Nil)
  getter right : (Node | Nil)

  def initialize(num : Int32)
    @value = num
    @left = nil
    @right = nil
  end

  def insert(new_node_num : Int)
    if @value >= new_node_num 
      if @left.nil? 
        @left = Node.new(new_node_num) 
      else 
        @left.try( &.insert(new_node_num) )
      end     
    else
      if @right.nil? 
        @right = Node.new(new_node_num)
      else 
        @right.try( &.insert(new_node_num) )
      end
    end
  end

  def search(num : Int32) : Node | Nil 
    return self if num == @value 
    if @value >= num 
      if @left.nil?
        nil 
      else 
        @left.try( &.search(num) )
      end
    else 
      if @right.nil? 
        nil 
      else 
        @right.try( &.search(num) )
      end
    end
  end

  # This needed _the block type defined_ for the block passing to work. 
  def each(&block : Int32 -> _) : Nil 
    @left.try( &.each(&block) ) 
    yield self.value 
    @right.try( &.each(&block) ) 
  end

  def children? : Bool 
    !@left.nil? || !@right.nil?
  end 

  def delete(value)

  end

end 