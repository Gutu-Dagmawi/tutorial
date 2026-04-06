# frozen_string_literal: true

module Programming
  def code_python
    puts 'I am currently writing python'
  end
end

module SelfAware
  def what_am_i
    puts "I am a #{self.class} with a name #{name}"
  end
end

class Person
  include Programming
  extend SelfAware

  attr_accessor :name, :sex
  attr_reader :age

  @@instance_count = 0

  def initialize(name, age, sex)
    @name = name
    @age = age
    @sex = sex
    @@instance_count += 1
  end

  def self.instance_count
    puts "I have #{@@instance_count} instances right now"
  end

  def introduce
    puts "I'm #{name} and #{age} years old. In addition, a #{sex}."
  end

  private

  def walk(_address)
    puts "#{name} is walking"
  end

  public

  def speak(dialogue)
    puts "#{name} is saying #{dialogue}"
  end
end

Person.instance_count
Person.what_am_i

person1 = Person.new('Guy', 19, 'Male')
person1.introduce
person1.code_python

Person.instance_count
person1.speak('hello!')
