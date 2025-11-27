class Node
  # include Iterator(Int32)   ## define next method.
  include Enumerable(Int32)   ## define each method.

  property value : Int32
  property left : Node?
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

  def delete(value)
    delete_node(value, self, nil)
    self
  end

  private def delete_node(value : Int32, node : Nil, parent_node : Node?)
    raise("wish Crystal would be smarter and a not-nil! would not need a nil case")
  end

  private def delete_node(value : Int32, node : Node, parent_node : Node?)
    if node.value == value && parent_node
      attach_children_to_parent(parent_node, node, node.left, node.right)
    elsif node.value > value && node.left
      delete_node(value, node.left, parent_node = node)
    elsif node.value < value && node.right
      delete_node(value, node.right, parent_node = node)
    end
  end

  private def attach_children_to_parent(parent_node : Node, node : Node, left : Nil, right : Nil)
    if parent_node.left == node
      parent_node.left = nil
    else
      parent_node.right = nil
    end
  end

  private def attach_children_to_parent(parent_node : Node, node : Node, left : Node, right : Nil)
    if parent_node.left == node
      parent_node.left = left
    else
      parent_node.right = left
    end
  end

  private def attach_children_to_parent(parent_node : Node, node : Node, left : Nil, right : Node)
    if parent_node.left == node
      parent_node.left = right
    else
      parent_node.right = right
    end
  end

  private def attach_children_to_parent(parent_node : Node, node : Node, left : Node, right : Node)
    # fail("Not implemente yet.")
    # Find leftst of the right tree to delete 

    leftmost_node = right.leftmost
    leftmost_node.left = left 

    if parent_node.left == node 
      parent_node.left = leftmost_node
    else
      parent_node.right = leftmost_node
    end
  end
end
