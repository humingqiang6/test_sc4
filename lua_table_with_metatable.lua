-- Define a basic table that will serve as our object
local Person = {}
Person.__index = Person  -- This allows us to access methods in the Person table

-- Constructor function to create a new person
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)  -- Set the metatable to Person so it can access methods
    return obj
end

-- Method to get the person's name
function Person:get_name()
    return self.name
end

-- Method to get the person's age
function Person:get_age()
    return self.age
end

-- Method to set the person's age
function Person:set_age(new_age)
    self.age = new_age
end

-- Method to introduce the person
function Person:introduce()
    return "Hello, my name is " .. self.name .. " and I am " .. self.age .. " years old."
end

-- Metamethod to define what happens when we try to access a non-existent property
function Person:__index(key)
    return "Property '" .. key .. "' does not exist"
end

-- Metamethod to define what happens when we try to convert the object to a string
function Person:__tostring()
    return "Person Object: " .. self.name .. " (Age: " .. self.age .. ")"
end

-- Metamethod to define what happens when we add two Person objects
function Person:__add(other)
    return Person:new(self.name .. " & " .. other.name, math.floor((self.age + other.age) / 2))
end

-- Create some example instances
local john = Person:new("John", 25)
local jane = Person:new("Jane", 30)

-- Test the methods
print(john:introduce())  -- Output: Hello, my name is John and I am 25 years old.
print(jane:get_name())   -- Output: Jane
print(jane:get_age())    -- Output: 30
jane:set_age(31)
print(jane:get_age())    -- Output: 31

-- Test metamethods
print(john)              -- Output: Person Object: John (Age: 25)
print(john.missing_prop) -- Output: Property 'missing_prop' does not exist

-- Test adding two Person objects
local couple = john + jane
print(couple)            -- Output: Person Object: John & Jane (Age: 28)

return Person