-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.QOLOPWEATHERLOCAL
-- Decompile time: 0.65 ms

local v1

while true do
    v1 = os.date("*t", os.time())
    ;((game:GetService("ReplicatedStorage")):WaitForChild("QOLOPWEATHERREMOTE")):FireServer((tostring(v1.hour)) .. ":" .. (tostring(v1.min)))
    task.wait(60)
end