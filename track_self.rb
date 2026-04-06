SHOW = false

def log(label)
  puts "#{label}: #{self.inspect}" if SHOW
end

log("T0 (top-level)")

module M
  def self.included(base)
    base.class_eval do
      log("M1 (inside class_eval from included)")
    end
  end

  def instance_method_in_m
    log("M2 (instance method from module)")
  end
end

module P
  def greet
    log("P1 (prepended method)")
    super
  end
end

class A
  log("A1 (class body)")

  include M
  prepend P

  def initialize
    log("A2 (initialize)")
  end

  def greet
    log("A3 (instance method greet)")
  end

  def self.class_method
    log("A4 (class method)")
  end
end

class B < A
  log("B1 (class body)")

  def greet
    log("B2 (overridden greet)")
    super
  end
end

obj = B.new
log("T1 (after object creation)")

obj.greet
log("T2 (after greet call)")

A.class_method

obj.instance_method_in_m

# Singleton class manipulation
class << obj
  log("S1 (inside singleton class)")

  def singleton_method
    log("S2 (singleton method)")
  end
end

obj.singleton_method

# instance_eval
obj.instance_eval do
  log("E1 (inside instance_eval)")
end

# class_eval
B.class_eval do
  log("C1 (inside class_eval on B)")
end

# block test
def block_tester
  log("BT1 (inside method before yield)")
  yield
end

block_tester do
  log("BT2 (inside block)")
end