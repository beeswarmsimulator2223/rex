-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons.Font
-- Decompile time: 0.76 ms

local v1 = ("rbxassetid://%*"):format((require(script.Parent.BuilderIconsFallback)))
return {
    Regular = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular),
    Filled = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Bold),
    Fallback = {
        Regular = Font.new(v1, Enum.FontWeight.Regular),
        Filled = Font.new(v1, Enum.FontWeight.Bold),
    },
}