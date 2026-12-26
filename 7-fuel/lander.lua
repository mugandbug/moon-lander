local worlds = {
    { name = "Moon", gravity = 2 },
    { name = "Mars", gravity = 4 },
    { name = "Earth", gravity = 10 },
}

local function ask(question)
    io.write(question)
    return tonumber(io.read())
end

local function draw(height)
    for level = 10, 1, -1 do
        local picture = "|"
        if level == math.ceil(height / 10) then
            picture = "|   A"
        end
        print(picture)
    end
    print("=========")
end

print("Moon Lander!")
for number, place in ipairs(worlds) do
    print(number .. ". " .. place.name)
end
local world = worlds[ask("Land where? ")] or worlds[1]

local height = 100
local speed = 10
local fuel = 60

while height > 0 do
    draw(height)
    print("Height: " .. height .. "  Speed: " .. speed .. "  Fuel: " .. fuel)
    local burn = ask("Burn: ") or 0
    if burn > fuel then burn = fuel end
    if burn < 0 then burn = 0 end
    fuel = fuel - burn
    speed = speed + world.gravity - burn
    height = height - speed
end

if speed <= 5 then
    print(world.name .. " landing! Fuel left: " .. fuel)
else
    print("Crunch! Too fast.")
end
