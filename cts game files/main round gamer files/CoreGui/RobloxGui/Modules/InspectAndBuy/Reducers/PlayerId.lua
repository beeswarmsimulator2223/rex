-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.PlayerId
-- Decompile time: 1.01 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetPlayerId = require(Parent_2.Actions.SetPlayerId)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPlayerId.name] = function(a1, a2) -- Line: 7
    return a2.playerId
end

return createReducer("", v1)