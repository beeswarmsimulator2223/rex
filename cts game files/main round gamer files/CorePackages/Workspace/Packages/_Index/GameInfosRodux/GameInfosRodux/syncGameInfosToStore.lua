-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameInfosRodux.GameInfosRodux.syncGameInfosToStore
-- Decompile time: 3.87 ms

local v1
local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)

require(Parent.DiscoveryTypes)

local tutils = require(Parent.tutils)
local FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon = (require(Parent.SharedFlags)).FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = (require(Parent.SharedFlags)).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local u26 = if FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon then
    true
else
    if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then nil else true
local u28 = {creator = true}

local function toStoreItem(a1) -- Line: 27; upvalues: u26 (val)
    local v1 = {
        universeId = a1.universeId,
        rootPlaceId = a1.placeId,
        name = a1.name,
        playerCount = a1.playerCount,
        contentMaturity = a1.contentMaturity,
        gameMinimumAge = a1.minimumAge,
        gameAgeDisplayName = a1.ageRecommendationDisplayName,
    }
    v1.creator = if a1.creatorId then
        {id = a1.creatorId, name = a1.creatorName}
    else
        if not a1.creatorName then nil else {id = a1.creatorId, name = a1.creatorName}
    v1.ratingAuthority = if not u26 then nil else a1.ratingAuthority
    v1.ageRatingDisplayText = if not u26 then nil else a1.ageRatingDisplayText
    v1.ratingMinimizedIconContentId = if not u26 then nil else a1.ratingMinimizedIconContentId
    v1.ratingMinimizedIconAspectRatio = if not u26 then nil else a1.ratingMinimizedIconAspectRatio
    v1.ratingFullIconContentId = if not u26 then nil else a1.ratingFullIconContentId
    v1.ratingFullIconAspectRatio = if not u26 then nil else a1.ratingFullIconAspectRatio

    return v1
end

local function isUnchanged(a1, a2) -- Line: 61; upvalues: tutils (val), Cryo (val), u28 (val)
    if not a1 or not tutils.shallowEqual(a1, Cryo.Dictionary.join(a1, a2), u28) then
        return false
    end

    local creator = a2.creator

    if creator == nil then
        return true
    end

    return tutils.shallowEqual(a1.creator, creator)
end

local function syncVotesToStore(a1) -- Line: 81; upvalues: DataHydration (val); types: a1: table
    local totalDownVotes, totalUpVotes, v1, v2
    local v3 = DataHydration.Game.getVotesStore(false)
    local v4 = {}
    local v5 = false
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        totalUpVotes = j.totalUpVotes
        totalDownVotes = j.totalDownVotes

        if totalUpVotes ~= nil and totalDownVotes ~= nil then
            v1 = v3.getVote(i)
            v2 = v1 and v1.data(false)

            if not v2 or v2.upVotes ~= totalUpVotes or v2.downVotes ~= totalDownVotes then
                v4[i] = {upVotes = totalUpVotes, downVotes = totalDownVotes}
                v5 = true
            end
        end
    end

    if v5 then
        v3.updateVoteItems(v4)
    end
end

return function(a1)
    -- Line: 109
    -- upvalues: DataHydration (val), toStoreItem (val), Cryo (val), tutils (val), u28 (val), syncVotesToStore (val)
    -- types: a1: table
    local creator, creator_2, v1, v2, v3, v4
    local v5 = DataHydration.Game.getGameInfoStore(false)
    local v6 = {}
    local v7 = false
    local v8 = nil
    local v9 = nil

    for i, j in a1, v8, v9 do
        v4 = toStoreItem(j)
        v1 = v5.getGameInfo(i)
        v2 = if not v1 then nil else v1.data(false)
        creator = if not v2 then nil else v2.creator

        if creator and v4.creator then
            v4.creator = Cryo.Dictionary.join(creator, v4.creator)
        end

        if not v2 then
            v3 = false
        elseif tutils.shallowEqual(v2, Cryo.Dictionary.join(v2, v4), u28) then
            creator_2 = v4.creator
            v3 = if creator_2 ~= nil then tutils.shallowEqual(v2.creator, creator_2) else true
        else
            v3 = false
        end

        if not v3 then
            v6[i] = v4
            v7 = true
        end
    end

    if v7 then
        v5.updateGameInfos(v6, false)
    end

    syncVotesToStore(v10)
end