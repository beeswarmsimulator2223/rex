-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.createFriendsRequestsStore
-- Decompile time: 29.49 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local mergeListsWithoutDuplicates = require(DataHydration.DataHydrationUtils).mergeListsWithoutDuplicates

require(Parent.Signals)

local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local FFlagFriendsStoresRealtimeListener = require(Parent.SharedFlags).FFlagFriendsStoresRealtimeListener
local FFlagAddFriendsPageUpdateOnNewFriendshipRequest = require(Parent.SharedFlags).FFlagAddFriendsPageUpdateOnNewFriendshipRequest
local FFlagAddFriendsPageKeepAcceptedRequest = require(Parent.SharedFlags).FFlagAddFriendsPageKeepAcceptedRequest
local Requests = require(script.Parent.Requests)

require(script.Parent.FriendsRequestsStoreTypes)

local FriendsStore = require(DataHydration.Friends.FriendsStore)
local FriendshipNotifications = require(DataHydration.Friends.FriendshipNotifications)
local EventType = FriendshipNotifications.EventType
local u71 = game:DefineFastInt("FriendsRequestsPageSize", 25)
local u77 = game:DefineFastInt("FriendsRequestsCacheTtlSec", 0)

local function getCacheTTL(a1) -- Line: 51; types: a1: number
    if a1 > 0 then
        return a1
    end

    return (1 / 0)
end

local function normalizeId(a1) -- Line: 55
    if a1 == nil then
        return nil
    end

    return (tostring(a1))
end

local function normalizeCursor(a1) -- Line: 62; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

local function normalizeFriendRequest(a1) -- Line: 69
    local v1, v2
    local id = a1.id

    if not (if id ~= nil then tostring(id) else nil) then
        return nil
    end

    local friendRequest = a1.friendRequest
    local v3 = nil

    if a1.mutualFriendsList then
        v2 = {}

        for i, j in a1.mutualFriendsList do
            table.insert(v2, (tostring(j)))
        end

        v3 = v2
    end

    v2 = {}
    v2.id = v1
    v2.isUnseen = a1.isUnseen
    v2.sentAt = if not friendRequest then
        nil
    else
        if not friendRequest.sentAt then nil else DateTime.fromIsoDate(friendRequest.sentAt)
    v2.sourceUniverseId = if not friendRequest then nil else friendRequest.sourceUniverseId
    v2.originSourceType = if not friendRequest then nil else friendRequest.originSourceType
    v2.contactName = if not friendRequest then nil else friendRequest.contactName
    v2.mutualFriendsIds = v3

    return v2
end

local function normalizeGetFriendRequestsResponse(a1) -- Line: 99; upvalues: normalizeFriendRequest (val)
    local v1
    local v2 = {}

    for i, j in if not a1 then {} else if not a1.data then {} else a1.data do
        v1 = normalizeFriendRequest(j)

        if v1 then
            table.insert(v2, v1)
        end
    end

    local nextPageCursor = if not a1 then nil else a1.nextPageCursor
    local v3 = if nextPageCursor == nil then nil else if nextPageCursor ~= "" then nextPageCursor else nil

    return {requests = v2, nextPageCursor = v3, hasMore = v3 ~= nil}
end

local function updateFriendshipStatusesForPage(a1) -- Line: 122; upvalues: FriendsStore (val); types: a1: table
    local v1 = FriendsStore.get()

    for i, j in a1.requests do
        v1.UpdateFriendshipStatus(j.id, Enum.FriendStatus.FriendRequestReceived)
    end
end

local function mergeFriendsRequestsPage(a1, a2, a3)
    -- Line: 129
    -- upvalues: mergeListsWithoutDuplicates (val)
    -- types: a2: table
    if not a1 then
        return {
            requests = a2.requests,
            nextPageCursor = a2.nextPageCursor,
            hasMore = a2.hasMore,
        }
    end

    if a1.nextPageCursor ~= a3 then
        return a1
    end

    return {
        requests = mergeListsWithoutDuplicates(a1.requests, a2.requests, "id"),
        nextPageCursor = a2.nextPageCursor,
        hasMore = a2.hasMore,
    }
end

local function resolveLocalUserId(a1) -- Line: 157; upvalues: LocalUserIdStore (val), getLocalPlayerUserId (val)
    local v1 = LocalUserIdStore.getCurrentUserId(a1)

    if v1 ~= "" then
        return v1
    end

    local v2 = getLocalPlayerUserId()

    if v2 then
        return (tostring(v2))
    end

    return ""
end

return function()
    -- Line: 166
    -- upvalues: createDataCache (val), u77 (val), createDataResolver (val), Requests (val), u71 (val)
    -- upvalues: normalizeGetFriendRequestsResponse (val), updateFriendshipStatusesForPage (val)
    -- upvalues: FFlagFriendsStoresRealtimeListener (val), mergeFriendsRequestsPage (val), LocalUserIdStore (val)
    -- upvalues: getLocalPlayerUserId (val), DataStatus (val), FFlagShowRequestsInCarouselForAllUsers (val)
    -- upvalues: FriendsStore (val), EventType (val), FFlagAddFriendsPageUpdateOnNewFriendshipRequest (val)
    -- upvalues: FFlagAddFriendsPageKeepAcceptedRequest (val), FriendshipNotifications (val)
    local u7 = createDataCache(if not (u77 > 0) then (1 / 0) else u77)
    local u9 = createDataCache()
    local u11 = createDataCache()
    local u12 = false
    local u13 = nil

    local function stageSessionId(a1) -- Line: 202; upvalues: u13 (ref); types: a1: string?
        u13 = if a1 == "" then nil else a1
    end

    local u18 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u7,
        fetchFn = function(a1, a2)
            -- Line: 210
            -- upvalues: u12 (ref), Requests (upval), u71 (upval), u13 (ref), normalizeGetFriendRequestsResponse (upval)
            -- upvalues: updateFriendshipStatusesForPage (upval), FFlagFriendsStoresRealtimeListener (upval)
            -- upvalues: mergeFriendsRequestsPage (upval)
            local u6 = if not u12 then a2.data(false) else nil
            u12 = false
            local nextPageCursor = if not u6 then nil else u6.nextPageCursor

            return ((Requests.GetFriendsRequests(nextPageCursor, u71, u13)):andThen(function(a1)
                -- Line: 217
                -- upvalues: normalizeGetFriendRequestsResponse (upval), updateFriendshipStatusesForPage (upval)
                -- upvalues: u6 (val), FFlagFriendsStoresRealtimeListener (upval), a2 (val)
                -- upvalues: mergeFriendsRequestsPage (upval), nextPageCursor (val)
                local v1 = normalizeGetFriendRequestsResponse(a1)
                updateFriendshipStatusesForPage(v1)

                local v2 = u6

                if FFlagFriendsStoresRealtimeListener and u6 then
                    v2 = a2.data(false) or u6
                end

                return (mergeFriendsRequestsPage(v2, v1, nextPageCursor))
            end)):catch(function(a1) -- Line: 228
                error(a1)
            end)
        end,
    })
    local u22 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u9,
        fetchFn = function(a1) -- Line: 238; upvalues: Requests (upval)
            return Requests.GetFriendRequestsCount():andThen(function(a1) -- Line: 239
                if a1 and a1.count then
                    return a1.count
                end

                return 0
            end)
        end,
    })
    local u26 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u11,
        fetchFn = function(a1) -- Line: 249; upvalues: Requests (upval)
            return Requests.GetNewFriendRequestsCount():andThen(function(a1) -- Line: 250
                if a1 and a1.count then
                    return a1.count
                end

                return 0
            end)
        end,
    })

    local function removeFriendRequestByUserId(a1)
        -- Line: 365
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val), u7 (val)
        local v1, v2
        local v3 = LocalUserIdStore.getCurrentUserId(false)

        if v3 == "" then
            v2 = getLocalPlayerUserId()
            v1 = if not v2 then "" else tostring(v2)
        else
            v1 = v3
        end

        v3 = u18.getCachedItem(v1).data(false)

        if v3 == nil then
            return
        end

        v2 = {}
        local v4 = false

        for i, j in v3.requests do
            if j.id == a1 then
                v4 = true
            else
                table.insert(v2, j)
            end
        end

        if not v4 then
            return
        end

        u7.replaceItem(
            v1,
            {requests = v2, nextPageCursor = v3.nextPageCursor, hasMore = v3.hasMore}
        )
    end

    local function appendNewUserId(a1)
        -- Line: 390
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val)
        -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u13 (ref), u12 (ref), u7 (val)
        -- upvalues: FriendsStore (upval)
        local v1, v2, v3, v4

        if not (if a1 ~= nil then tostring(a1) else nil) then
            return
        end

        local v5 = LocalUserIdStore.getCurrentUserId(false)

        if v5 == "" then
            v3 = getLocalPlayerUserId()
            v2 = if not v3 then "" else tostring(v3)
        else
            v2 = v5
        end

        v5 = u18.getCachedItem(v2).data(false)
        v3 = {isUnseen = true, id = v1}

        if v5 ~= nil then
            v4 = {v3}

            for i, j in v5.requests do
                if j.id ~= v1 then
                    table.insert(v4, j)
                end
            end

            u7.replaceItem(
                v2,
                {
                    requests = v4,
                    nextPageCursor = v5.nextPageCursor,
                    hasMore = v5.hasMore,
                }
            )
        elseif not FFlagShowRequestsInCarouselForAllUsers then
            u7.replaceItem(
                v2,
                {hasMore = false, requests = {v3}}
            )
        else
            local v6 = LocalUserIdStore.getCurrentUserId(false)

            if v6 == "" then
                local v7 = getLocalPlayerUserId()
                v4 = if not v7 then "" else tostring(v7)
            else
                v4 = v6
            end

            if not u18.isRequestInQueueOrInFlight(v4) then
                u13 = nil
                u12 = true

                u18.fetchItem(v4)
            end
        end

        FriendsStore.get().UpdateFriendshipStatus(v1, Enum.FriendStatus.FriendRequestReceived)
    end

    local u47 = nil

    if FFlagFriendsStoresRealtimeListener then
        u47 = FriendshipNotifications.observe(
            function() -- Line: 463; upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval)
                local v1 = LocalUserIdStore.getCurrentUserId(false)

                if v1 ~= "" then
                    return v1
                end

                local v2 = getLocalPlayerUserId()

                if v2 then
                    return (tostring(v2))
                end

                return ""
            end,
            function(a1)
                -- Line: 433
                -- upvalues: EventType (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val)
                -- upvalues: FFlagAddFriendsPageUpdateOnNewFriendshipRequest (upval), appendNewUserId (val)
                -- upvalues: FFlagAddFriendsPageKeepAcceptedRequest (upval), removeFriendRequestByUserId (val)
                -- upvalues: u22 (val)
                local v1
                local eventType = a1.eventType
                local v2 = false

                if eventType == EventType.Requested then
                    v2 = not a1.isLocalUserSender
                end

                local v3 = v2

                if not v3 then
                    v3 = true

                    if eventType ~= EventType.Declined then
                        v3 = eventType == EventType.Created
                    end
                end

                if not v3 then
                    return
                end

                local v4 = LocalUserIdStore.getCurrentUserId(false)

                if v4 == "" then
                    local v5 = getLocalPlayerUserId()
                    v1 = if not v5 then "" else tostring(v5)
                else
                    v1 = v4
                end

                if v2 then
                    v4 = u18.getCachedItem(v1).data(false) ~= nil

                    if FFlagAddFriendsPageUpdateOnNewFriendshipRequest and v4 then
                        appendNewUserId(a1.otherUserId)
                    end
                elseif eventType == EventType.Declined or not FFlagAddFriendsPageKeepAcceptedRequest then
                    removeFriendRequestByUserId(a1.otherUserId)
                end

                if u22.isRequestInQueueOrInFlight(v1)
                    or u22.getCachedItem(v1).data(false) ~= nil then
                    u22.refetchItem(v1)
                end
            end
        )
    end

    return {
        getFriendsRequests = function(a1)
            -- Line: 304
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val), u13 (ref), u12 (ref)
            -- types: a1: table?
            local v1, v2
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            if a1 and a1.skipFetch then
                return u18.getCachedItem(v1)
            end

            if a1 and a1.forceFetch then
                local sessionId = if not a1 then nil else a1.sessionId
                local v4 = LocalUserIdStore.getCurrentUserId(false)

                if v4 == "" then
                    local v5 = getLocalPlayerUserId()
                    v2 = if not v5 then "" else tostring(v5)
                else
                    v2 = v4
                end

                if not u18.isRequestInQueueOrInFlight(v2) then
                    u13 = if sessionId == "" then nil else sessionId
                    u12 = true

                    u18.fetchItem(v2)
                end
            end

            local sessionId_2 = if not a1 then nil else a1.sessionId
            u13 = if sessionId_2 == "" then nil else sessionId_2

            return u18.getAndFetchItem(v1)
        end,
        fetchMoreFriendsRequests = function(a1)
            -- Line: 256
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val), DataStatus (upval)
            -- upvalues: u13 (ref)
            -- types: a1: string?
            local v1, v2
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            v3 = u18.getCachedItem(v1)
            v2 = v3.data(false)

            if v2 ~= nil and v2.hasMore and v2.nextPageCursor ~= nil then
                if (v3.status(false)) == DataStatus.NotReady
                    or u18.isRequestInQueueOrInFlight(v1) then
                    return
                end

                u13 = if a1 == "" then nil else a1
                u18.fetchItem(v1)
            end
        end,
        refetchFriendRequests = function(a1)
            -- Line: 277
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u18 (val), u13 (ref), u12 (ref)
            -- types: a1: string?
            local v1
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            if u18.isRequestInQueueOrInFlight(v1) then
                return
            end

            u13 = if a1 == "" then nil else a1
            u12 = true

            u18.fetchItem(v1)
        end,
        declineAllFriendRequests = function()
            -- Line: 289
            -- upvalues: Requests (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval), u7 (val), u9 (val)
            return (Requests.DeclineAllFriendRequests()):andThen(function(a1)
                -- Line: 290
                -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u7 (upval), u9 (upval)
                local v1
                local v2 = LocalUserIdStore.getCurrentUserId(false)

                if v2 == "" then
                    local v3 = getLocalPlayerUserId()
                    v1 = if not v3 then "" else tostring(v3)
                else
                    v1 = v2
                end

                u7.replaceItem(
                    v1,
                    {hasMore = false, requests = {}}
                )

                u9.replaceItem(v1, 0)

                return a1
            end)
        end,
        removeFriendRequestByUserId = removeFriendRequestByUserId,
        appendNewUserId = appendNewUserId,
        getFriendsRequestCount = function(a1)
            -- Line: 325
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u22 (val)
            -- types: a1: table?
            local v1, v2
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            if a1 and a1.skipFetch then
                return u22.getCachedItem(v1)
            end

            if a1 and a1.forceFetch then
                local fetchItem = u22.fetchItem
                local v4 = LocalUserIdStore.getCurrentUserId(false)

                if v4 == "" then
                    local v5 = getLocalPlayerUserId()
                    v2 = if not v5 then "" else tostring(v5)
                else
                    v2 = v4
                end

                fetchItem(v2)
            end

            return u22.getAndFetchItem(v1)
        end,
        refetchFriendRequestCount = function() -- Line: 321; upvalues: u22 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local fetchItem = u22.fetchItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            fetchItem(v1)
        end,
        getNewFriendsRequestCount = function(a1)
            -- Line: 341
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u26 (val)
            -- types: a1: table?
            local v1
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            if a1 and a1.skipFetch then
                return u26.getCachedItem(v1)
            end

            return u26.getAndFetchItem(v1)
        end,
        refetchNewFriendRequestCount = function() -- Line: 351; upvalues: u26 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local fetchItem = u26.fetchItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            fetchItem(v1)
        end,
        clearNewFriendRequest = function()
            -- Line: 359
            -- upvalues: Requests (upval), u11 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            return (Requests.ClearNewFriendRequests()):andThen(function()
                -- Line: 360
                -- upvalues: u11 (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
                local v1
                local replaceItem = u11.replaceItem
                local v2 = LocalUserIdStore.getCurrentUserId(false)

                if v2 == "" then
                    local v3 = getLocalPlayerUserId()
                    v1 = if not v3 then "" else tostring(v3)
                else
                    v1 = v2
                end

                replaceItem(v1, 0)
            end)
        end,
        clearNewFriendRequestCount = function() -- Line: 355; upvalues: u11 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local replaceItem = u11.replaceItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            replaceItem(v1, 0)
        end,
        clear = function() -- Line: 468; upvalues: u18 (val), u22 (val), u26 (val)
            u18.clear()
            u22.clear()
            u26.clear()
        end,
        dispose = function() -- Line: 474; upvalues: u18 (val), u22 (val), u26 (val), u47 (ref)
            u18.dispose()
            u22.dispose()
            u26.dispose()

            if u47 then
                u47()
            end
        end,
    }
end