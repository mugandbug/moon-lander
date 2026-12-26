local worlds = {
    { name = "Moon", gravity = 2 },
    { name = "Mars", gravity = 4 },
    { name = "Earth", gravity = 10 },
}

print("Moon Lander!")
for number, place in ipairs(worlds) do
    print(number .. ". " .. place.name)
end
io.write("Land where? ")
local world = worlds[tonumber(io.read())]

local height = 100
local speed = 10

while height > 0 do
    print("Height: " .. height .. "  Speed: " .. speed)
    io.write("Burn: ")
    local burn = tonumber(io.read())
    speed = speed + world.gravity - burn
    height = height - speed
end

if speed <= 5 then
    print(world.name .. " landing!")
else
    print("Crunch! Too fast.")
end
