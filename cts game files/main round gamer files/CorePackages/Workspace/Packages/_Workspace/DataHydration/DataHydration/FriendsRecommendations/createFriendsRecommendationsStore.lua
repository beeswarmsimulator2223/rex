-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.createFriendsRecommendationsStore
-- Decompile time: 4.79 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local Requests = require(script.Parent.Requests)

require(script.Parent.FriendsRecommendationsStoreTypes)

local ContextType = require(script.Parent.Enums.ContextType)
local FFlagShowClassmatesOnPYMK = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)
local u46 = {
    [ContextType.None] = true,
    [ContextType.MutualFriends] = true,
    [ContextType.Frequents] = true,
    [ContextType.Contacts] = true,
}

if FFlagShowClassmatesOnPYMK then
    u46[ContextType.Classmates] = true
end

local function resolveTargetUserId() -- Line: 32; upvalues: LocalUserIdStore (val), getLocalPlayerUserId (val)
    local v1 = LocalUserIdStore.getCurrentUserId(false)

    if v1 ~= "" then
        return v1
    end

    local v2 = getLocalPlayerUserId()

    if v2 then
        return (tostring(v2))
    end

    return ""
end

local function normalizeRecommendation(a1) -- Line: 41; upvalues: u46 (val)
    local contactId
    local v1 = {
        id = tostring((if not a1.contactId then nil else if a1.contactId == "" then nil else a1.contactId) or a1.id),
        rank = a1.rank or 0,
    }
    v1.hasIncomingFriendRequest = not not a1.friendRequest
    v1.type = if not contactId then "User" else "Contact"
    v1.contactProps = {
        contactId = contactId,
        displayName = a1.displayName,
        thumbnailEntities = a1.thumbnailEntities,
    }
    local v2 = {
        contextType = if not a1.contextType then
            nil
        else
            if not u46[a1.contextType] then nil else a1.contextType,
    }
    local mutualFriendsCount = a1.mutualFriendsCount
        or a1.mutualFriendsList and #a1.mutualFriendsList or nil
    v2.mutualFriendsCount = mutualFriendsCount
    v1.contextProps = v2

    return v1
end

return function()
    -- Line: 66
    -- upvalues: createDataCache (val), createDataResolver (val), Requests (val), LocalUserIdStore (val)
    -- upvalues: getLocalPlayerUserId (val), Cryo (val), normalizeRecommendation (val)
    local u1 = createDataCache()
    local u5 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        fetchFn = function(a1, a2)
            -- Line: 71
            -- upvalues: Requests (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval), Cryo (upval)
            -- upvalues: normalizeRecommendation (upval)
            -- types: a1: string
            local v1
            local GetFriendsRecommendations = Requests.GetFriendsRecommendations
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            return (GetFriendsRecommendations(v1, a1)):andThen(function(a1)
                -- Line: 73
                -- upvalues: Cryo (upval), normalizeRecommendation (upval)
                local v1 = if not a1.data then
                    nil
                else
                    Cryo.List.map(a1.data, normalizeRecommendation)

                if v1 then
                    table.sort(
                        v1,
                        function(a1, a2) -- Line: 79
                            return (a1.rank or 0) < (a2.rank or 0)
                        end
                    )
                end

                return {data = v1, recommendationRequestId = a1.recommendationRequestId}
            end)
        end,
    })

    return {
        getFriendsRecommendations = function(a1, a2) -- Line: 92; upvalues: u5 (val); types: a1: string, a2: table?
            if a2 and a2.skipFetch then
                return u5.getCachedItem(a1)
            end

            if a2 and a2.forceFetch and not u5.isRequestInQueueOrInFlight(a1) then
                u5.fetchItem(a1)
            end

            return u5.getAndFetchItem(a1)
        end,
        refreshFriendsRecommendations = function(a1) -- Line: 107; upvalues: u5 (val); types: a1: string
            return u5.fetchItem(a1)
        end,
        removeFriendsRecommendationByUserId = function(a1, a2) -- Line: 113; upvalues: u5 (val), u1 (val); types: a1: string, a2: string
            local v1 = u5.getCachedItem(a1).data(false)

            if v1 ~= nil and v1.data ~= nil then
                local v2 = {}

                for i, j in v1.data do
                    if j.id ~= a2 then
                        table.insert(v2, j)
                    end
                end

                u1.replaceItem(
                    a1,
                    {data = v2, recommendationRequestId = v1.recommendationRequestId}
                )
            end
        end,
        clear = function() -- Line: 130; upvalues: u5 (val)
            u5.clear()
        end,
        dispose = function() -- Line: 134; upvalues: u5 (val)
            u5.dispose()
        end,
    }
end