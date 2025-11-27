class Node
  # include Iterator(Int32)   ## define next method.
  include Enumerable(Int32) ## define each method.

  property value : Int32
  property left  : Node? 
  property right : Node? 


  def initialize(@value : Int32, 
    @left : Node? = nil, @right : Node? = nil)
  end

  # This needed _the block type defined_ for the block passing to work.
  def each(&block : Int32 -> _) : Nil
    @left.try(&.each(&block))
    yield self.value
    @right.try(&.each(&block))
  end

  def insert(data : Int)
    if data == @value && @left
      @left = Node.new(data, @left, @right).insert(@left.not_nil!.value)
    elsif data == @value
      @left = Node.new(data, nil, nil)
    elsif data < @value && @left
      @left.not_nil!.insert(data)
    elsif data < @value
      @left = Node.new(data, nil, nil)
    elsif data > @value && @right
      @right.not_nil!.insert(data)
    elsif data > @value
      @right = Node.new(data, nil, nil)
    end
  end

  def search(num : Int32) : Node?
    if num == @value
      self
    elsif @value >= num
      @left.try(&.search(num))
    else
      @right.try(&.search(num))
    end
  end
    
  def leftmost : Node
    @left.try(&.leftmost) || self
  end


  def search_parent(num : Int32) : {Node?, Node?} | Nil
    if num == @value
      {nil, self} # Root Node
    elsif num == @left.try(&.value)
      {self, self.left} 
    elsif num == @right.try(&.value)
      {self, self.right}
    elsif @value >= num
      @left.try(&.search_parent(num)) #Try passes Nil values through.
    else
      @right.try(&.search_parent(num))
    end
  end

    
  def delete(val : Int32)
    search_parent(val).try do |tuple|
      parent_node = tuple[0]
      node = tuple[1]
      delete_node(parent_node, node) 
    end
  end 
  
  delete_node(_nil : Nil, _nil : Nil)
    fail
  end

  delete_node(_parent_node : Nil, node : Node)
    #Root Node
    # Eliminate Left Node take over the value
    case {node.left, node.right}
    when {Nil, Node}
      node.value = node.right.not_nil!.value
      node.left  = node.right.not_nil!.left
      node.right = node.right.not_nil!.right 
    when {Node, Nil}
      node.value = node.left.not_nil!.value
      node.left  = node.left.not_nil!.left
      node.right = node.left.not_nil!.right 
    when {Nil, Nil}
      node.value = nil
    else 
      fail()
    end
  end

  delete_node(parent_node : Node, node : Node )
    case {node.left, node.right}
    when {Nil, Node}
      fail #??
    when {Node, Nil}
      fail #??
    when {Node, Node}
      fail #??
    when {Nil, Nil}
      # Eliminate Node in Parent.
      if parent_node.left.try(&.value) == node.value
        parent_node.left = nil
      else
        parent_node.right = nil
      end
    else
      fail()
    end
  end


end
