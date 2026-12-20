-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.PlayerKeys
-- Decompile time: 2.62 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions
local AddPlayer = require(Actions.AddPlayer)
local RemovePlayer = require(Actions.RemovePlayer)
local SetPlayerLeaderstat = require(Actions.SetPlayerLeaderstat)

local function createKey(a1, a2, a3) -- Line: 10; types: a1: userdata
    local v1 = nil

    if a2 ~= nil and a3 ~= nil and a3[a1.UserId] ~= nil then
        v1 = a3[a1.UserId][a2]
    end

    local v2 = {name = a1.DisplayName:upper()}
    v2.stat = v1 and tonumber(v1) or v1

    return v2
end

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: createKey (val), AddPlayer (val), SetPlayerLeaderstat (val), Cryo (val), RemovePlayer (val)
    local v1
    local name = a3.gameStats[1] and a3.gameStats[1].name or nil

    if a1 and name == a1.primaryStat then
        local v2

        if a2.type ~= AddPlayer.name and a2.type ~= SetPlayerLeaderstat.name then
            if a2.type ~= RemovePlayer.name then
                return a1
            end

            v1 = {primaryStat = name}
            local join = Cryo.Dictionary.join
            local keys = a1.keys
            v2 = {}
            v2[a2.player] = Cryo.None
            v1.keys = join(keys, v2)

            return v1
        end

        v1 = {primaryStat = name}
        local join_2 = Cryo.Dictionary.join
        local keys_2 = a1.keys
        v2 = {}
        v2[a2.player] = (createKey(a2.player, name, a3.playerStats))
        v1.keys = join_2(keys_2, v2)

        return v1
    end

    v1 = {}

    for k, v in pairs(a3.players) do
        v1[v] = (createKey(v, name, a3.playerStats))
    end

    return {primaryStat = name, keys = v1}
end