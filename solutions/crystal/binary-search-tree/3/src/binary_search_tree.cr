class Node
  # include Iterator(Int32)
  include Enumerable(Int32)

  property value  : Int32
  property left   : (Node | Nil)
  property right  : (Node | Nil)
  property parent : (Node | Nil)

  def initialize(data : Int32, left : (Node | Nil) = nil, right : (Node | Nil) = nil) 
    @value  = data
    @left   = left
    @right  = right
  end

  def insert(data : Int)
    if data == @value && @left
      new_node = Node.new(data, @left, @right)
      new_node.insert(@left.not_nil!.value)
      @left = new_node 
    elsif data == @value 
      @left = Node.new(data)
    elsif data < @value && @left
      @left.not_nil!.insert(data)
    elsif data < @value 
      @left = Node.new(data)
    elsif data > @value && @right
      @right.not_nil!.insert(data)
    elsif data > @value 
      @right = Node.new(data)
    end
  end

  def search(num : Int32) : Node | Nil
    return self if num == @value
    if @value >= num
      if @left.nil?
        nil
      else
        @left.try(&.search(num))
      end
    else
      if @right.nil?
        nil
      else
        @right.try(&.search(num))
      end
    end
  end

  # This needed _the block type defined_ for the block passing to work.
  def each(&block : Int32 -> _) : Nil
    @left.try(&.each(&block))
    yield self.value
    @right.try(&.each(&block))
  end

  # def each() : Nil
  #   @left.try(&.each{|v| yield v })
  #   yield self.value
  #   @right.try(&.each{|v| yield v })
  # end



  ## Trying to create delete.

  def each_children(&block : Int32 -> _) : Nil
    @left.try(&.each(&block))
    @right.try(&.each(&block))
  end

  

  def children? : Bool
    !@left.nil? || !@right.nil?
  end

  def delete_node_at(value : Int32) : Nil
    if    self.left.try(&.value)  == value
      @left = nil
    elsif self.right.try(&.value) == value
      @right = nil
    end
  end

  def swap_nodes(node : Node , new_node : Node)
    node.value = new_node.value 
    node.left  = new_node.left
    node.right = new_node.right 
  end 

  def delete(value : Int32) : Nil
    searched_node = self.search(value)
    node_parent   = searched_node.try(&.parent)

  
    if self == searched_node && self.children? 
      right = self.right
      left = self.left
      if left && !right  
        swap_nodes(self, left)
      elsif right && !left 
        swap_nodes(self, right)
      else #both nodes exist
          # look for the next value up in right. 

      end

    end
    if !searched_node.nil?
        node_parent.try(&.delete_node_at(value))
      # insert the children's values.
      if searched_node.try(&.children?)
        searched_node.try &.each_children do |v|
          node_parent.try(&.insert(v))
        end
      end
    end 
  end
end
