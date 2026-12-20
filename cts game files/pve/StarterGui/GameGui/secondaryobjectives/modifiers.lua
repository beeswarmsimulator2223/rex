-- Script path: game:GetService("StarterGui").GameGui.secondaryobjectives.modifiers
-- Decompile time: 2.06 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")
game:GetService("TweenService")

local Lighting = game:GetService("Lighting")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent = script.Parent

Parent:WaitForChild("template")
TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)

local v1 = {
    Density = 0.6,
    Offset = 0.4,
    Glare = 0.14,
    Haze = 2.19,
    Color = Color3.fromRGB(255, 255, 255),
    Decay = Color3.fromRGB(81, 87, 97),
}
require((ReplicatedStorage:WaitForChild("modifier_colors")))

v1 = Lighting:FindFirstChildOfClass("Atmosphere")

if v1 and v1.Density then end

if v1 and v1.Offset then end

function clear() -- Line: 24; upvalues: Parent (val)
    for k, v in pairs(Parent:GetChildren()) do
        if v:IsA("Frame") and v.Name ~= "template" then
            v:Destroy()
        end
    end
end