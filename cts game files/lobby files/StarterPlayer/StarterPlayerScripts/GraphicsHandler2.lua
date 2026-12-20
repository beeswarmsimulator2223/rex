-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GraphicsHandler2
-- Decompile time: 1.00 ms

local WindLines = require(script.WindLines)
local WindShake = require(script.WindShake)
local WindShake2 = require(script.WindShake2)

WindShake:SetDefaultSettings({WindSpeed = 20, WindDirection = Vector3.new(1, 0, 0.30000001192092896), WindPower = 0.2})
WindShake2:SetDefaultSettings({WindSpeed = 20, WindDirection = Vector3.new(1, 0, 0.30000001192092896), WindPower = 0.05})
WindLines:Init({Direction = Vector3.new(1, 0, 0.30000001192092896), Speed = 20, Lifetime = 1.5, SpawnRate = 1})
WindShake:Init()
WindShake2:Init()