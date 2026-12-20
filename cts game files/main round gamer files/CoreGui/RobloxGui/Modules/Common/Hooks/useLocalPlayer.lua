-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Hooks.useLocalPlayer
-- Decompile time: 0.59 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local useProperty = require(CorePackages.Workspace.Packages.GuiObjectUtils).useProperty

return function() -- Line: 5; upvalues: useProperty (val), Players (val)
    return useProperty(Players, "LocalPlayer")
end