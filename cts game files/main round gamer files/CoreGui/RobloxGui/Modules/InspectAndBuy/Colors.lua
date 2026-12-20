-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Colors
-- Decompile time: 1.87 ms

local CorePackages = game:GetService("CorePackages")
local Color = require(CorePackages.Workspace.Packages.AppCommonLib).Color
local v1 = {
    Obsidian = Color.Color3FromHex(1579291),
    Carbon = Color.Color3FromHex(2040099),
    Slate = Color.Color3FromHex(2303271),
    Flint = Color.Color3FromHex(3750717),
    Graphite = Color.Color3FromHex(6645352),
    Pumice = Color.Color3FromHex(12435134),
    Black = Color3.fromRGB(0, 0, 0),
    White = Color3.fromRGB(255, 255, 255),
    Gray1 = Color.Color3FromHex(1644825),
    Gray2 = Color.Color3FromHex(7697781),
    Gray4 = Color.Color3FromHex(14935011),
    GrayBackground = Color.Color3FromHex(14211288),
    Green = Color.Color3FromHex(45167),
    DisabledGreen = Color.Color3FromHex(10273956),
}
local v2 = {
    __newindex = function(a1, a2, a3) -- Line: 25
    end,
    __index = function(a1, a2) -- Line: 26
        error("Colors table has no value: " .. tostring(a2))
    end,
}

setmetatable(v1, v2)

return v1