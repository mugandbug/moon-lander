local gravity = 2
local height = 100
local speed = 10

print("Moon Lander!")
while height > 0 do
    print("Height: " .. height .. "  Speed: " .. speed)
    io.write("Burn: ")
    local burn = tonumber(io.read())
    speed = speed + gravity - burn
    height = height - speed
end

if speed <= 5 then
    print("Moon landing!")
else
    print("Crunch! Too fast.")
end
