-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.PlayerName
-- Decompile time: 0.97 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetPlayerName = require(Parent_2.Actions.SetPlayerName)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPlayerName.name] = function(a1, a2) -- Line: 7
    return a2.playerName
end

return createReducer("", v1)