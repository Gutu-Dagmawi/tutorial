# frozen_string_literal: true

# A parent class
class Parent
  @@class_variable = 'cv'
  @class_instance_variable = 'civ'

  def initialize(name)
    @name = name
  end

  def self.occupation
    puts "I'm a #{self.class}"
  end

  def self.my_class_variable
    @@class_variable
  end

  class << self
    attr_reader :class_instance_variable
  end

  private

  def private_method
    puts 'This is a private instance method'
  end

  public

  def public_method
    puts 'This is a public instance method'
  end
end

# A child class
class Child < Parent
  @@class_variable = 'cv overridden'
  @class_instance_variable = 'child CIV'
  attr_accessor :name, :age

  def initialize(name, age)
    super(name)
    @age = age
  end

  def self.my_class_variable
    @@class_variable
  end

  class << self
    attr_reader :class_instance_variable
  end
end

child_instance = Child.new('Tesfaye', 12)
child_instance.public_method

puts Child.my_class_variable
puts Parent.my_class_variable

puts Parent.class_instance_variable
puts Child.class_instance_variable

puts "#{child_instance.name} is a child instance with an age of #{child_instance.age}"
