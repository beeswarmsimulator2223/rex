-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.useInstantStats
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local getGameInfoStore = DataHydration.Game.getGameInfoStore
local getVotesStore = DataHydration.Game.getVotesStore
local DataStatus = DataHydration.DataStatus

return function(a1)
    -- Line: 33
    -- upvalues: getGameInfoStore (val), getVotesStore (val), SignalsReact (val), DataStatus (val)
    -- types: a1: number
    local v1 = tostring(a1)
    local v2 = getGameInfoStore(false).getAndFetchGameInfo(v1)
    local v3 = getVotesStore(false).getAndFetchVote(v1)
    local v4 = SignalsReact.useSignalState(v2.data)
    local v5 = SignalsReact.useSignalState(v2.status)
    local v6 = SignalsReact.useSignalState(v3.data)
    local v7 = SignalsReact.useSignalState(v3.status)
    local v8 = v5 == DataStatus.NotReady
    local v9 = v7 == DataStatus.NotReady

    return {
        visits = if v4 == nil then nil else v4.totalVisits,
        players = if v4 == nil then nil else v4.playerCount,
        likes = if v6 == nil then nil else v6.upVotes,
        visitsLoading = v8,
        playersLoading = v8,
        likesLoading = v9,
    }
end