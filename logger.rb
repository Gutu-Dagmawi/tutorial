module Logger
  def call
    puts "before"
    super
    puts "after"
  end
end

module ClassMethods
  def meta
    "class method"
  end
end

class A
  def call
    puts "A"
  end
end

class B < A
  prepend Logger
  extend ClassMethods
end

B.new.call
B.meta