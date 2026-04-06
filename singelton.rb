# frozen_string_literal: true

require_relative 'anatomy'
require_relative 'inheritance'

my_child = Child.new('name', 12)
another_child = Child.new('another name', 12)
def my_child.only_child
  puts "I'm an only child"
end

my_child.class.class_eval do
  def only_child
    puts "I'm an only child method defined on the singleton class"
  end
end

my_child.only_child
another_child.only_child
