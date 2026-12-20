-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["set_theme.local 2"]
-- Decompile time: 1.03 ms

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u14 = ReplicatedStorage:WaitForChild("THEME")

ReplicatedStorage:WaitForChild("THEME_ALT")
task.wait(1)

local u22 = {"BackgroundColor3", "Color", "ImageColor3", "TextColor3"}
local v1 = #u22

for i = 1, v1 do
    for k, v in pairs(CollectionService:GetTagged((("THEME_%*"):format(i)))) do
        pcall(function() -- Line: 18; upvalues: v (val), u22 (val), i (val), u14 (val)
            local v1 = u22[i]
            v[v1] = u14.Value
        end)
    end
end