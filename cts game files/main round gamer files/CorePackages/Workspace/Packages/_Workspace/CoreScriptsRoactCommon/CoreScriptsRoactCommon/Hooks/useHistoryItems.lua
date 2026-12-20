-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Hooks.useHistoryItems
-- Decompile time: 5.68 ms

local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local React = require(Parent.React)
local Traversal = CoreScriptsRoactCommon.Traversal
local default = (require(Traversal.LocalTraversalHistory)).default
local getGameInfoStore = DataHydration.Game.getGameInfoStore
local getVotesStore = DataHydration.Game.getVotesStore

local function getNMostRecentUniqueUniverseIds(a1, a2) -- Line: 24; types: a1: table, a2: number?
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        if not v2[j] then
            v2[j] = true
            table.insert(v1, j)
        end
    end

    return v1
end

local function getHistoryInfo(a1, a2) -- Line: 37
    return {
        name = a1.name,
        placeId = tonumber(a1.rootPlaceId),
        universeId = tonumber(a1.universeId),
        rating = a2.rating,
    }
end

return function(a1)
    -- Line: 47
    -- upvalues: React (val), Signals (val), default (val), getNMostRecentUniqueUniverseIds (val)
    -- upvalues: getGameInfoStore (val), getVotesStore (val), SignalsReact (val)
    -- types: a1: number?
    local u1 = a1 or 2
    return (SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 49
                -- upvalues: Signals (upval), default (upval), u1 (val), getNMostRecentUniqueUniverseIds (upval)
                -- upvalues: getGameInfoStore (upval), getVotesStore (upval)
                return (Signals.createComputed(function(a1)
                    -- Line: 50
                    -- upvalues: default (upval), u1 (upval), getNMostRecentUniqueUniverseIds (upval)
                    -- upvalues: getGameInfoStore (upval), getVotesStore (upval)
                    local v1, v2
                    local v3 = {}
                    local v4 = default:getUniverseHistorySignal(u1)(a1)
                    local v5 = getNMostRecentUniqueUniverseIds(v4, u1)
                    local v6 = getGameInfoStore(a1).getAndFetchGameInfos(v5)
                    local v7 = getVotesStore(a1).getAndFetchVotes(v5)
                    local v8 = nil
                    local v9 = nil
                    local v10 = a1

                    for i, j in v5, v8, v9 do
                        v1 = if not v6[j] then
                            nil
                        else
                            if not v6[j].data then nil else v6[j].data(v10)
                        v2 = if not v7[j] then
                            nil
                        else
                            if not v7[j].data then nil else v7[j].data(v10)

                        if v1 and v2 then
                            table.insert(
                                v3,
                                {
                                    name = v1.name,
                                    placeId = tonumber(v1.rootPlaceId),
                                    universeId = tonumber(v1.universeId),
                                    rating = v2.rating,
                                }
                            )
                        end
                    end

                    return v3
                end))
            end,
            {u1, getGameInfoStore, getVotesStore}
        ))
    ))
end