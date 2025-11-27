class Node
  # include Iterator(Int32)
  # include Enumerable(Int32)

  getter value : Int32
  property left : (Node | Nil)
  property right : (Node | Nil)
  property parent : (Node | Nil)

  def initialize(num : Int32, parent : (Node | Nil) = nil)
    @value = num
    @left = nil
    @right = nil
    @parent = parent
  end

  def insert(new_node_num : Int)
    if @value >= new_node_num
      if @left.nil?
        @left = Node.new(new_node_num, self)
      else
        @left.try(&.insert(new_node_num))
      end
    else
      if @right.nil?
        @right = Node.new(new_node_num, self)
      else
        @right.try(&.insert(new_node_num))
      end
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

  # # Trying to create delete.

  def each_children(&block : Int32 -> _) : Nil
    @left.try(&.each(&block))
    @right.try(&.each(&block))
  end

  def children? : Bool
    !@left.nil? || !@right.nil?
  end

  def delete_node_at(value : Int32) : Nil
    if self.left.try(&.value) == value
      @left = nil
    elsif self.right.try(&.value) == value
      @right = nil
    end
  end

  def delete(value : Int32) : Nil
    node = self.search(value)
    node_parent = node.try(&.parent)
    if !node.nil?
      if node_parent.nil? && node.try(&.children?)
        # case root w/ children...
      else
        node_parent.try(&.delete_node_at(value))
      end
      if node.try(&.children?)
        node.each_children do |v|
          node_parent.try(&.insert(v))
        end
      end
    end
  end
end
