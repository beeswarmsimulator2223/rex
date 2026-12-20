-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.TeamColors
-- Decompile time: 2.24 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddTeam = require(Actions.AddTeam)
local RemoveTeam = require(Actions.RemoveTeam)
local SetTeamColor = require(Actions.SetTeamColor)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddTeam.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.team] = a2.team.TeamColor

    return join(a1, v1)
end

v1[RemoveTeam.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.team] = Cryo.None

    return join(a1, v1)
end

v1[SetTeamColor.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.team] = a2.teamColor

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))