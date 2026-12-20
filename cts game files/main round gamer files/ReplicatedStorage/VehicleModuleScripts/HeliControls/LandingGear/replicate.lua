-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.LandingGear.replicate
-- Decompile time: 3.01 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent.Parent.Parent

if Parent and Parent:IsA("Actor") and Parent:IsDescendantOf((workspace:WaitForChild("Vehicles"))) then
    local v1 = Parent:WaitForChild("HullNode", 10)

    if not v1 or (Parent.Name:sub(8, #Parent.Name)) == LocalPlayer.Name then
        return
    end

    require(ReplicatedStorage:WaitForChild("helimodules"))

    local Parent_2 = require(script.Parent)
    local Config = v1:WaitForChild("Config", 10)

    if not Config then
        warn("Config folder not found in helicopter model")
        return
    end

    local Config_2 = Config:WaitForChild("Config", 10)

    if not Config_2 then
        warn("Config module not found in Config folder")
        return
    end

    local v2 = require(Config_2)
    v1:WaitForChild("Wheels", 10)
    Parent_2.new(v1, v2, nil, true)
end