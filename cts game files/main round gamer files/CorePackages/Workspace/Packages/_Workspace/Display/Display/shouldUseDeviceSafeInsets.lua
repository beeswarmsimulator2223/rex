-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Display.Display.shouldUseDeviceSafeInsets
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local SharedFlags = require(Parent.SharedFlags)

return SharedFlags.FFlagLuaAppUseDeviceSafeInsetsForAppContainer
    and SharedFlags.FFlagLuaAppSupportDeviceSafeInsets