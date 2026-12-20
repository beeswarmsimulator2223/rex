-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.Style
-- Decompile time: 0.90 ms

local BattleSkin = (game:GetService("Players").LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("BattleSkin")
return {
    Theme = require(BattleSkin:WaitForChild("Theme")),
    Skin = require(BattleSkin:WaitForChild("Skin")),
}