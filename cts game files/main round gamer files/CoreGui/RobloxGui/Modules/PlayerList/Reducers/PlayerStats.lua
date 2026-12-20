-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerStats
-- Decompile time: 1.83 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayer = require(Actions.AddPlayer)
local RemovePlayer = require(Actions.RemovePlayer)
local SetPlayerLeaderstat = require(Actions.SetPlayerLeaderstat)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddPlayer.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {[a2.userId] = {}}
    )
end

v1[RemovePlayer.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = Cryo.None

    return join(a1, v1)
end

v1[SetPlayerLeaderstat.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    if a1[a2.userId] == nil then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    local userId = a2.userId
    local join_2 = Cryo.Dictionary.join
    local v2 = a1[a2.userId]
    local v3 = {}
    v3[a2.leaderstat] = a2.value
    v1[userId] = (join_2(v2, v3))

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))