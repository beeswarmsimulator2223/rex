-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.ScreenSize
-- Decompile time: 0.82 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local SetScreenSize = require(Actions.SetScreenSize)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetScreenSize.name] = function(a1, a2) -- Line: 12
    return {X = a2.sizeX, Y = a2.sizeY}
end

return (createReducer(
    {X = 1000, Y = 1000},
    v1
))