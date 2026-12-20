-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.CreateLayoutValues
-- Decompile time: 0.79 ms

local CorePackages = game:GetService("CorePackages")
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local Constants = require(script.Parent.Parent.TopBar.Constants)
local CreateLayoutValues = PlayerList.Common.CreateLayoutValues

return function(a1) -- Line: 9; upvalues: CreateLayoutValues (val), Constants (val)
    return CreateLayoutValues(a1, Constants)
end