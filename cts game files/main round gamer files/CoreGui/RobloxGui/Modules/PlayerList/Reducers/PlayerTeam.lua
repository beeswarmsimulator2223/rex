-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerTeam
-- Decompile time: 1.69 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayerToTeam = require(Actions.AddPlayerToTeam)
local RemovePlayerFromTeam = require(Actions.RemovePlayerFromTeam)
local RemovePlayer = require(Actions.RemovePlayer)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddPlayerToTeam.name] = function(a1, a2) -- Line: 12; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.player.UserId] = a2.team

    return join(a1, v1)
end

v1[RemovePlayerFromTeam.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.player.UserId] = Cryo.None

    return join(a1, v1)
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 24; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.player.UserId] = Cryo.None

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))