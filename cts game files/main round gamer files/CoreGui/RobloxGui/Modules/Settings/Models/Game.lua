-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Models.Game
-- Decompile time: 0.83 ms

local u0 = {}

function u0.new() -- Line: 16
    return {}
end

function u0.fromGameCache(a1) -- Line: 21; upvalues: u0 (val)
    local v1 = u0.new()
    v1.universeId = a1.UniverseId
    v1.placeId = a1.PlaceId
    v1.name = a1.Name
    v1.playerCount = a1.PlayerCount
    v1.imageToken = a1.ImageToken
    v1.totalUpVotes = a1.VoteData.UpVotes
    v1.totalDownVotes = a1.VoteData.DownVotes

    return v1
end

function u0.fromJsonData(a1) -- Line: 33; upvalues: u0 (val)
    local v1 = u0.new()
    v1.universeId = a1.universeId
    v1.placeId = a1.placeId
    v1.name = a1.name
    v1.playerCount = a1.playerCount
    v1.imageToken = a1.imageToken
    v1.totalUpVotes = a1.totalUpVotes
    v1.totalDownVotes = a1.totalDownVotes

    return v1
end

return u0