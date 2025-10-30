-- Define a table with methods and metatable
local Person = {}
Person.__index = Person  -- This allows access to methods in the Person table

-- Constructor function to create a new instance
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get the name
function Person:get_name()
    return self.name
end

-- Method to get the age
function Person:get_age()
    return self.age
end

-- Method to set the age
function Person:set_age(new_age)
    self.age = new_age
end

-- Method to get a description
function Person:description()
    return "Name: " .. self.name .. ", Age: " .. self.age
end

-- Metamethod to define what happens when we print the object
function Person.__tostring(self)
    return self:description()
end

-- Metamethod to define what happens when we compare two Person objects
function Person.__eq(self, other)
    return self.name == other.name and self.age == other.age
end

-- Metamethod to define what happens when we concatenate two Person objects
function Person.__concat(self, other)
    return self:description() .. " | " .. other:description()
end

-- Create instances of the Person class
local person1 = Person:new("Alice", 30)
local person2 = Person:new("Bob", 25)

-- Test the functionality
print("Person 1: " .. tostring(person1))
print("Person 2: " .. tostring(person2))

print("\nTesting equality:")
print("person1 == person2:", person1 == person2)

print("\nTesting concatenation:")
print("person1 .. person2:", person1 .. person2)

-- Test method calls
person1:set_age(31)
print("\nAfter updating Alice's age:")
print("Person 1: " .. tostring(person1))

return Person