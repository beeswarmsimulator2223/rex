-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerDropDown
-- Decompile time: 1.52 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local OpenPlayerDropDown = require(Actions.OpenPlayerDropDown)
local ClosePlayerDropDown = require(Actions.ClosePlayerDropDown)
local RemovePlayer = require(Actions.RemovePlayer)
local SetPlayerListVisibility = require(Actions.SetPlayerListVisibility)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPlayerListVisibility.name] = function(a1, a2) -- Line: 18
    if not a2.isVisible then
        return {isVisible = false}
    end

    return a1
end

v1[OpenPlayerDropDown.name] = function(a1, a2) -- Line: 28
    return {isVisible = true, selectedPlayer = a2.selectedPlayer}
end

v1[ClosePlayerDropDown.name] = function(a1, a2) -- Line: 35
    return {isVisible = false, selectedPlayer = a1.selectedPlayer}
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 42
    if a2.player == a1.selectedPlayer then
        return {isVisible = false}
    end

    return a1
end

return (createReducer(
    {isVisible = false},
    v1
))