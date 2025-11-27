class Node
  # include Iterator(Int32)   ## define next method.
  include Enumerable(Int32) ## define each method.

  property value : Int32
  property left  : Node? 
  property right : Node? 


  def initialize(@value : Int32, 
    @left : Node? = nil, @right : Node? = nil)
  end

  def insert(data : Int)
    if data == @value && @left
      new_node = Node.new(data, @left, @right)
      new_node.insert(@left.not_nil!.value) # Checked @left at top so not nil can't fail.
      @left = new_node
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

  def swap_parent(new_node : Node?) : Node?
    search_parent(self.value).try do |parent|
      case self.value
      when parent.left.try(&.value) 
        parent.left = new_node
        parent 
      when parent.right.try(&.value)
        parent.right = new_node
        parent
      else
        nil
      end
    end
  end

  def search_parent(num : Int32) : Node?
    if num == @value
      nil
    elsif num == @left.try(&.value) || num == @right.try(&.value)
      self
      ## fix below?
    elsif @value > num
      @left.try(&.search_parent(num)) #Try passes Nil values through.
    else
      @right.try(&.search_parent(num))
    end
  end

  # This needed _the block type defined_ for the block passing to work.
  def each(&block : Int32 -> _) : Nil
    @left.try(&.each(&block))
    yield self.value
    @right.try(&.each(&block))
  end
  
  def delete(num : Int32): Node?
    search(num).try do |node|
      case {left = node.left, right = node.right}
      when {Nil, Nil}
        node.swap_parent(nil)
      when {Nil, Node}
        node.swap_parent(right)
      when {Node, Nil}
        node.swap_parent(left)
      when {Node, Node}
        succ = right.not_nil!.leftmost
        node.value = succ.value
        succ.delete(succ.value) 
      end
    end
  end
end
