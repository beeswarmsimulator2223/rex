-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.createFriendsStore
-- Decompile time: 61.71 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local mergeListsWithoutDuplicates = require(DataHydration.DataHydrationUtils).mergeListsWithoutDuplicates
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagFriendsStoreSortOnlineFriendsByRank = SharedFlags.FFlagFriendsStoreSortOnlineFriendsByRank
local FFlagPresenceRefetchTelemetryEnabled = require(DataHydration.Flags.FFlagPresenceRefetchTelemetryEnabled)
local FFlagAddFriendsPageTrustedFriendRequestSection = require(Parent.SharedFlags).FFlagAddFriendsPageTrustedFriendRequestSection
local FFlagPresenceLocationType = SharedFlags.FFlagPresenceLocationType
local FFlagFriendsStoresRealtimeListener = SharedFlags.FFlagFriendsStoresRealtimeListener
local Requests = require(DataHydration.Friends.Requests)
local FriendshipNotifications = require(DataHydration.Friends.FriendshipNotifications)
local EventType = FriendshipNotifications.EventType
local FindFriendsSort = require(DataHydration.Friends.Enums.FindFriendsSort)
local mapFriendshipStatusToEnum = require(DataHydration.Friends.mapFriendshipStatusToEnum)
local PresenceStore = require(DataHydration.Presence.PresenceStore)
local normalizePresenceRawData = require(DataHydration.Presence.normalizePresenceRawData)
local PresenceType = require(DataHydration.Presence.Enums.PresenceType)

require(DataHydration.Presence.createPresenceStore)
game:DefineFastInt("FriendsStoreProcessDelaySec", 1)

local function getFIntFriendsStoreProcessDelaySec() -- Line: 139
    return game:GetFastInt("FriendsStoreProcessDelaySec")
end

local u95 = game:DefineFastInt("OnlineFriendsCacheTtlSec", 0)
local u101 = game:DefineFastInt("IsFriendsWithCacheTtlSec", 0)
local u107 = game:DefineFastInt("AllFriendsCacheTtlSec", 0)
local u113 = game:DefineFastInt("FriendshipStatusCacheTtlSec", 0)
local u119 = game:DefineFastInt("FriendsCountCacheTtlSec", 0)

local function getCacheTTL(a1) -- Line: 149
    if a1 and a1 > 0 then
        return a1
    end

    return (1 / 0)
end

local u126 = game:DefineFastInt("FriendsPageSize", 50)
local u132 = game:DefineFastInt("InitialFriendsPageSize", 20)

local function normalizeId(a1) -- Line: 156
    if not a1 then
        return nil
    end

    return (tostring(a1))
end

local function normalizeStoredOnlineFriendRow(a1) -- Line: 164
    if a1 and type(a1) == "table" and a1.id ~= nil then
        return {id = tostring(a1.id), sortScore = tonumber(a1.sortScore) or 0}
    end

    return nil
end

local function normalizePresenceFromOnlineFriendsRow(a1)
    -- Line: 176
    -- upvalues: FFlagPresenceLocationType (val), normalizePresenceRawData (val)
    if a1 and type(a1) == "table" and a1.id ~= nil then
        local userPresence = a1.userPresence

        if userPresence and type(userPresence) == "table" then
            return normalizePresenceRawData(
                {
                    userPresenceType = userPresence.UserPresenceType,
                    lastLocation = userPresence.lastLocation,
                    lastOnline = userPresence.lastOnline,
                    gameId = userPresence.gameInstanceId,
                    placeId = userPresence.placeId,
                    rootPlaceId = userPresence.rootPlaceId,
                    universeId = userPresence.universeId,
                    locationType = if not FFlagPresenceLocationType then nil else userPresence.UserLocationType,
                },
                a1.id
            )
        end

        return nil
    end

    return nil
end

local function normalizeFindFriendsNextCursor(a1) -- Line: 199; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

local function normalizeFindFriendsPageResponse(a1) -- Line: 206
    local id, v1
    local v2 = {}
    local v3 = if not a1 then {} else if not a1.PageItems then {} else a1.PageItems
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        id = j.id
        v1 = if id then tostring(id) else nil

        if v1 then
            table.insert(
                v2,
                {id = v1}
            )
        end
    end

    local NextCursor = if not a1 then nil else a1.NextCursor
    v3 = if NextCursor == nil then nil else if NextCursor ~= "" then NextCursor else nil

    return {
        friends = v2,
        nextCursor = v3,
        hasMore = if not a1 then v3 ~= nil else if a1.HasMore == nil then v3 ~= nil else a1.HasMore,
    }
end

local function mergeListsWithoutDuplicates_2(a1, a2, a3)
    -- Line: 229
    -- upvalues: Cryo (val)
    -- types: a1: table?, a2: table?, a3: string?
    if a2 and #a2 ~= 0 then
        if a1 and #a1 ~= 0 then
            local u14 = Cryo.List.toSet(
                Cryo.List.map(
                    a1,
                    function(a1) -- Line: 237; upvalues: a3 (val)
                        if a3 then
                            return a1[a3]
                        end

                        return a1
                    end
                )
            )
            return Cryo.List.join(
                table.clone(a1),
                (Cryo.List.filter(
                    a2,
                    function(a1) -- Line: 242; upvalues: a3 (val), u14 (val)
                        return not u14[if not a3 then a1 else a1[a3]]
                    end
                ))
            )
        end

        return a2
    end

    if a1 then
        return a1
    end

    return {}
end

local function mergeAllFriendsPage(a1, a2, a3)
    -- Line: 250
    -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (val), mergeListsWithoutDuplicates (val)
    -- upvalues: mergeListsWithoutDuplicates_2 (val)
    -- types: a1: table?, a2: table, a3: string?
    if not a1 then
        return {friends = a2.friends, nextCursor = a2.nextCursor, hasMore = a2.hasMore}
    end

    local nextCursor = a1.nextCursor

    if (if nextCursor == nil then nil else if nextCursor ~= "" then nextCursor else nil)
        ~= (if a3 == nil then nil else if a3 ~= "" then a3 else nil) then
        return a1
    end

    local v1 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        mergeListsWithoutDuplicates_2(a1.friends, a2.friends, "id")
    else
        mergeListsWithoutDuplicates(a1.friends, a2.friends, "id")

    return {friends = v1, nextCursor = a2.nextCursor, hasMore = a2.hasMore}
end

local function resolveLocalUserId(a1) -- Line: 282; upvalues: LocalUserIdStore (val), getLocalPlayerUserId (val)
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
    -- Line: 291
    -- upvalues: PresenceStore (val), createDataCache (val), u95 (val), u101 (val), u107 (val), u113 (val), u119 (val)
    -- upvalues: LocalUserIdStore (val), getLocalPlayerUserId (val)
    -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (val), mergeListsWithoutDuplicates (val)
    -- upvalues: mergeListsWithoutDuplicates_2 (val), normalizePresenceRawData (val), PresenceType (val)
    -- upvalues: normalizeStoredOnlineFriendRow (val), normalizePresenceFromOnlineFriendsRow (val)
    -- upvalues: createDataResolver (val), Requests (val), mapFriendshipStatusToEnum (val), Cryo (val), u126 (val)
    -- upvalues: u132 (val), FindFriendsSort (val), normalizeFindFriendsPageResponse (val), mergeAllFriendsPage (val)
    -- upvalues: Signals (val), FFlagFriendsStoreSortOnlineFriendsByRank (val), DataStatus (val), EventType (val)
    -- upvalues: FFlagFriendsStoresRealtimeListener (val), FriendshipNotifications (val)
    -- upvalues: FFlagPresenceRefetchTelemetryEnabled (val)
    local u2 = PresenceStore.get()
    local u11 = createDataCache(if not u95 then (1 / 0) else if not (u95 > 0) then (1 / 0) else u95)
    local u20 = createDataCache(if not u101 then (1 / 0) else if not (u101 > 0) then (1 / 0) else u101)
    local u29 = createDataCache(if not u107 then (1 / 0) else if not (u107 > 0) then (1 / 0) else u107)
    local u30 = false
    local u39 = createDataCache(if not u113 then (1 / 0) else if not (u113 > 0) then (1 / 0) else u113)
    local v1 = createDataCache(if not u119 then (1 / 0) else if not (u119 > 0) then (1 / 0) else u119)
    local u49 = {}

    local function appendUserToAllFriends(a1)
        -- Line: 336
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u29 (val)
        -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), mergeListsWithoutDuplicates (upval)
        -- upvalues: mergeListsWithoutDuplicates_2 (upval)
        -- types: a1: string
        local v1, v2
        local v3 = LocalUserIdStore.getCurrentUserId(false)

        if v3 == "" then
            v2 = getLocalPlayerUserId()
            v1 = if not v2 then "" else tostring(v2)
        else
            v1 = v3
        end

        v3 = u29.getItem(v1).data(false)

        if v3 then
            v2 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
                mergeListsWithoutDuplicates_2(
                    v3.friends,
                    {{id = a1}},
                    "id"
                )
            else
                mergeListsWithoutDuplicates(
                    v3.friends,
                    {{id = a1}},
                    "id"
                )

            if #v2 == #v3.friends then
                return
            end

            u29.replaceItem(
                v1,
                {friends = v2, nextCursor = v3.nextCursor, hasMore = v3.hasMore}
            )
        end
    end

    local function UpdateIsFriendsWith(a1, a2)
        -- Line: 354
        -- upvalues: u20 (val), appendUserToAllFriends (val), u39 (val), u2 (val)
        -- types: a1: string, a2: boolean
        u20.replaceItem(a1, a2)

        if a2 then
            appendUserToAllFriends(a1)
            u39.replaceItem(a1, Enum.FriendStatus.Friend)
        end

        if not a2 then
            u2.UpdateUserPresence(
                a1,
                nil,
                {isUpdatedRealtime = false}
            )
        end
    end

    local function updateOnlineFriendDependecies(a1, a2)
        -- Line: 370
        -- upvalues: u2 (val), u20 (val), appendUserToAllFriends (val), u39 (val)
        u2.UpdateUserPresence(
            a1,
            a2,
            {isUpdatedRealtime = true}
        )

        u20.replaceItem(a1, true)
        appendUserToAllFriends(a1)
        u39.replaceItem(a1, Enum.FriendStatus.Friend)
    end

    local function updateOfflineFriendDependencies(a1)
        -- Line: 377
        -- upvalues: u2 (val), normalizePresenceRawData (upval), PresenceType (upval), u20 (val)
        -- upvalues: appendUserToAllFriends (val), u39 (val)
        u2.UpdateUserPresence(
            a1,
            (u2.GetPresenceByUserId(
                a1,
                {skipFetch = true}
            ).data(false))
                or normalizePresenceRawData({userPresenceType = PresenceType.Offline}),
            {isUpdatedRealtime = true}
        )

        u20.replaceItem(a1, true)
        appendUserToAllFriends(a1)
        u39.replaceItem(a1, Enum.FriendStatus.Friend)
    end

    local function applyGetOnlineFriendsResponseBody(a1)
        -- Line: 391
        -- upvalues: normalizeStoredOnlineFriendRow (upval), normalizePresenceFromOnlineFriendsRow (upval), u2 (val)
        -- upvalues: u20 (val), appendUserToAllFriends (val), u39 (val)
        local id, v1, v2, v3
        local data = a1 and a1.data or {}
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in data, v5, v6 do
            id = j.id
            v2 = if id then tostring(id) else nil
            v3 = normalizeStoredOnlineFriendRow(j)
            v1 = normalizePresenceFromOnlineFriendsRow(j)

            if v2 then
                v4[v2] = v3
                u2.UpdateUserPresence(
                    v2,
                    v1,
                    {isUpdatedRealtime = true}
                )

                u20.replaceItem(v2, true)
                appendUserToAllFriends(v2)
                u39.replaceItem(v2, Enum.FriendStatus.Friend)
            end
        end

        return v4
    end

    local u88 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u11,
        fetchFn = function(a1, a2)
            -- Line: 414
            -- upvalues: Requests (upval), u2 (val), normalizePresenceRawData (upval), PresenceType (upval)
            -- upvalues: applyGetOnlineFriendsResponseBody (val)
            -- types: a1: string
            local u5 = a2.data(false)

            if not u5 then
                u5 = {}
            end

            return ((Requests.GetOnlineFriends(a1)):andThen(function(a1)
                -- Line: 418
                -- upvalues: u5 (val), u2 (upval), normalizePresenceRawData (upval), PresenceType (upval)
                -- upvalues: applyGetOnlineFriendsResponseBody (upval)
                local id, v1
                local v2 = nil
                local v3 = nil

                for i, j in u5, v2, v3 do
                    id = j and j.id
                    v1 = if id then tostring(id) else nil

                    if v1 then
                        u2.UpdateUserPresence(
                            v1,
                            normalizePresenceRawData({userPresenceType = PresenceType.Offline}),
                            {isUpdatedRealtime = true}
                        )
                    end
                end

                return (applyGetOnlineFriendsResponseBody(a1))
            end)):catch(function(a1) -- Line: 435
                error(a1)
            end)
        end,
    })

    local function fetchFriendshipStatuses(a1)
        -- Line: 444
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), Requests (upval)
        -- upvalues: mapFriendshipStatusToEnum (upval)
        -- types: a1: table
        local v1
        local v2 = LocalUserIdStore.getCurrentUserId(false)

        if v2 == "" then
            local v3 = getLocalPlayerUserId()
            v1 = if not v3 then "" else tostring(v3)
        else
            v1 = v2
        end

        return (Requests.MultiGetFriendshipStatuses(v1, a1)):andThen(function(a1)
            -- Line: 447
            -- upvalues: mapFriendshipStatusToEnum (upval)
            local id, v1
            local data = a1 and a1.data or {}
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in data, v3, v4 do
                id = j.id
                v1 = if id then tostring(id) else nil

                if v1 then
                    v2[v1] = (mapFriendshipStatusToEnum(j.status))
                end
            end

            return v2
        end)
    end

    local u98 = createDataResolver({
        cache = u20,
        queueProcessDelaySec = game:GetFastInt("FriendsStoreProcessDelaySec"),
        fetchFn = function(a1)
            -- Line: 466
            -- upvalues: Cryo (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval), Requests (upval)
            -- upvalues: mapFriendshipStatusToEnum (upval), u39 (val)
            -- types: a1: table
            local v1
            local v2 = Cryo.Dictionary.keys(a1)
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                local v4 = getLocalPlayerUserId()
                v1 = if not v4 then "" else tostring(v4)
            else
                v1 = v3
            end

            return ((Requests.MultiGetFriendshipStatuses(v1, v2)):andThen(function(a1)
                -- Line: 447
                -- upvalues: mapFriendshipStatusToEnum (upval)
                local id, v1
                local data = a1 and a1.data or {}
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in data, v3, v4 do
                    id = j.id
                    v1 = if id then tostring(id) else nil

                    if v1 then
                        v2[v1] = (mapFriendshipStatusToEnum(j.status))
                    end
                end

                return v2
            end)):andThen(function(a1) -- Line: 468; upvalues: u39 (upval); types: a1: table
                local v1
                u39.replaceItems(a1)

                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1, v3, v4 do
                    v1 = j == Enum.FriendStatus.Friend
                    v2[i] = v1
                end

                return v2
            end)
        end,
    })
    local u107_2 = createDataResolver({
        cache = u39,
        queueProcessDelaySec = game:GetFastInt("FriendsStoreProcessDelaySec"),
        fetchFn = function(a1)
            -- Line: 486
            -- upvalues: Cryo (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval), Requests (upval)
            -- upvalues: mapFriendshipStatusToEnum (upval), u20 (val)
            -- types: a1: table
            local v1
            local v2 = Cryo.Dictionary.keys(a1)
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                local v4 = getLocalPlayerUserId()
                v1 = if not v4 then "" else tostring(v4)
            else
                v1 = v3
            end

            return ((Requests.MultiGetFriendshipStatuses(v1, v2)):andThen(function(a1)
                -- Line: 447
                -- upvalues: mapFriendshipStatusToEnum (upval)
                local id, v1
                local data = a1 and a1.data or {}
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in data, v3, v4 do
                    id = j.id
                    v1 = if id then tostring(id) else nil

                    if v1 then
                        v2[v1] = (mapFriendshipStatusToEnum(j.status))
                    end
                end

                return v2
            end)):andThen(function(a1) -- Line: 488; upvalues: u20 (upval); types: a1: table
                local v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1, v3, v4 do
                    v1 = j == Enum.FriendStatus.Friend
                    v2[i] = v1
                end

                u20.replaceItems(v2)

                return a1
            end)
        end,
    })
    local u115 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u29,
        fetchFn = function(a1, a2)
            -- Line: 506
            -- upvalues: u30 (ref), u126 (upval), u132 (upval), Requests (upval), FindFriendsSort (upval)
            -- upvalues: normalizeFindFriendsPageResponse (upval), updateOfflineFriendDependencies (val)
            -- upvalues: mergeAllFriendsPage (upval)
            local u6 = if not u30 then a2.data(false) else nil
            u30 = false
            local nextCursor = if not u6 then nil else u6.nextCursor

            return ((Requests.GetFindFriendsPage(
                a1,
                {
                    limit = if not u6 then u132 else u126,
                    cursor = nextCursor,
                    sort = FindFriendsSort.FriendshipScore,
                }
            )):andThen(function(a1)
                -- Line: 518
                -- upvalues: normalizeFindFriendsPageResponse (upval), updateOfflineFriendDependencies (upval)
                -- upvalues: mergeAllFriendsPage (upval), u6 (val), nextCursor (val)
                local v1 = normalizeFindFriendsPageResponse(a1)

                for i, j in v1.friends do
                    updateOfflineFriendDependencies(j.id)
                end

                return (mergeAllFriendsPage(u6, v1, nextCursor))
            end)):catch(function(a1) -- Line: 526
                error(a1)
            end)
        end,
    })
    local u119_2 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = v1,
        fetchFn = function(a1) -- Line: 536; upvalues: Requests (upval); types: a1: string
            return Requests.GetFriendsCountFromUserId(a1):andThen(function(a1) -- Line: 538
                if a1 then
                    return a1.count
                end

                return 0
            end)
        end,
    })
    local u123 = Signals.createComputed(function(a1)
        -- Line: 556
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u88 (val), u2 (val), u98 (val)
        -- upvalues: PresenceType (upval), FFlagFriendsStoreSortOnlineFriendsByRank (upval)
        local v1, v2, v3
        local v4 = LocalUserIdStore.getCurrentUserId(a1)

        if v4 == "" then
            v3 = getLocalPlayerUserId()
            v1 = if not v3 then "" else tostring(v3)
        else
            v1 = v4
        end

        v3 = u88.getAndFetchItem(v1).data(a1)

        if v3 == nil then
            return nil
        end

        local v5 = {}

        for k, v in pairs(v3) do
            if v then
                v2 = u2.GetPresenceByUserId(
                    v.id,
                    {skipFetch = true}
                ).data(a1)

                if u98.getCachedItem(v.id).data(a1)
                    and v2
                    and v2.userPresenceType
                    and v2.userPresenceType ~= PresenceType.Offline then
                    table.insert(
                        v5,
                        {id = v.id, sortScore = v.sortScore, presence = v2}
                    )
                end
            end
        end

        if FFlagFriendsStoreSortOnlineFriendsByRank then
            table.sort(
                v5,
                function(a1, a2) -- Line: 588
                    return a2.sortScore < a1.sortScore
                end
            )
        end

        return v5
    end)
    local u128 = Signals.createComputed(function(a1)
        -- Line: 603
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u88 (val)
        local v1
        local v2 = LocalUserIdStore.getCurrentUserId(a1)

        if v2 == "" then
            local v3 = getLocalPlayerUserId()
            v1 = if not v3 then "" else tostring(v3)
        else
            v1 = v2
        end

        return u88.getCachedItem(v1).status(a1)
    end)
    local u134 = Signals.createComputed(function(a1)
        -- Line: 640
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u115 (val), Cryo (upval), u98 (val)
        local v1, v2
        local v3 = LocalUserIdStore.getCurrentUserId(a1)

        if v3 == "" then
            v2 = getLocalPlayerUserId()
            v1 = if not v2 then "" else tostring(v2)
        else
            v1 = v3
        end

        v2 = u115.getAndFetchItem(v1).data(a1)

        if v2 == nil then
            return nil
        end

        return {
            friends = Cryo.List.filter(
                v2.friends or {},
                function(a1_2) -- Line: 651; upvalues: u98 (upval), a1 (val)
                    return u98.getCachedItem(a1_2.id).data(a1)
                end
            ),
            hasMore = v2.hasMore,
            nextCursor = v2.nextCursor,
        }
    end)
    local u138 = Signals.createComputed(function(a1)
        -- Line: 662
        -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u115 (val)
        local v1
        local v2 = LocalUserIdStore.getCurrentUserId(a1)

        if v2 == "" then
            local v3 = getLocalPlayerUserId()
            v1 = if not v3 then "" else tostring(v3)
        else
            v1 = v2
        end

        return u115.getCachedItem(v1).status(a1)
    end)
    local u154 = nil

    if FFlagFriendsStoresRealtimeListener then
        u154 = FriendshipNotifications.observe(
            function() -- Line: 741; upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval)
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
            function(a1) -- Line: 724; upvalues: EventType (upval), u39 (val), UpdateIsFriendsWith (val)
                local eventType = a1.eventType
                local FriendRequestSent = if eventType ~= EventType.Requested then
                    if eventType ~= EventType.Created then
                        if eventType == EventType.Destroyed then
                            Enum.FriendStatus.NotFriend
                        else
                            if eventType ~= EventType.Declined then
                                nil
                            else
                                Enum.FriendStatus.NotFriend
                    else
                        Enum.FriendStatus.Friend
                else
                    if not a1.isLocalUserSender then
                        Enum.FriendStatus.FriendRequestReceived
                    else
                        Enum.FriendStatus.FriendRequestSent

                if FriendRequestSent then
                    local otherUserId = a1.otherUserId
                    u39.replaceItem(otherUserId, FriendRequestSent)
                    UpdateIsFriendsWith(otherUserId, FriendRequestSent == Enum.FriendStatus.Friend)
                end
            end
        )
    end

    return {
        GetOnlineFriends = function()
            -- Line: 596
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u88 (val), u123 (val)
            local v1
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            u88.getAndFetchItem(v1)

            return u123
        end,
        GetOnlineFriendsStatus = function() -- Line: 608; upvalues: u128 (val)
            return u128
        end,
        RefetchOnlineFriends = function() -- Line: 814; upvalues: u88 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local fetchItem = u88.fetchItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            fetchItem(v1)
        end,
        GetOnlineFriendsByUniverseId = function(a1)
            -- Line: 612
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u88 (val), u49 (val), Signals (upval)
            -- upvalues: u123 (val)
            -- types: a1: string
            local v1, v2
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            u88.getAndFetchItem(v1)

            v3 = u49[a1]

            if v3 then
                return v3
            end

            v2 = Signals.createComputed(function(a1_2) -- Line: 621; upvalues: u123 (upval), a1 (val)
                local v1 = u123(a1_2)

                if not v1 then
                    return {}
                end

                local v2 = {}

                for i, j in v1 do
                    if j.presence and j.presence.universeId == a1 then
                        table.insert(v2, j)
                    end
                end

                return v2
            end)
            u49[a1] = v2

            return v2
        end,
        GetAllFriends = function()
            -- Line: 667
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u115 (val), u134 (val)
            local v1
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            u115.getAndFetchItem(v1)

            return u134
        end,
        GetAllFriendsStatus = function() -- Line: 674; upvalues: u138 (val)
            return u138
        end,
        FetchMoreFriends = function()
            -- Line: 678
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u115 (val), DataStatus (upval)
            local v1, v2
            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            v3 = u115.getCachedItem(v1)
            v2 = v3.data(false)

            if v2 ~= nil and v2.hasMore and v2.nextCursor ~= nil then
                if (v3.status(false)) == DataStatus.NotReady
                    or u115.isRequestInQueueOrInFlight(v1) then
                    return
                end

                u115.fetchItem(v1)
            end
        end,
        RefetchAllFriends = function()
            -- Line: 698
            -- upvalues: u30 (ref), u115 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            u30 = true
            local fetchItem = u115.fetchItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            fetchItem(v1)
        end,
        GetIsFriendWith = function(a1) -- Line: 704; upvalues: u98 (val); types: a1: string
            return u98.getAndFetchItem(a1)
        end,
        UpdateIsFriendsWith = UpdateIsFriendsWith,
        GetFriendsCountByUserId = function(a1, a2) -- Line: 818; upvalues: u119_2 (val); types: a1: string, a2: table?
            if a2 and a2.skipFetch then
                return u119_2.getCachedItem(a1)
            end

            return u119_2.getAndFetchItem(a1)
        end,
        RefreshFriendsCountByUserId = function(a1) -- Line: 825; upvalues: u119_2 (val); types: a1: string
            u119_2.fetchItem(a1)
        end,
        clear = function() -- Line: 928; upvalues: u88 (val), u98 (val), u115 (val), u107_2 (val), u119_2 (val), u49 (val)
            u88.clear()
            u98.clear()
            u115.clear()
            u107_2.clear()
            u119_2.clear()
            table.clear(u49)
        end,
        dispose = function()
            -- Line: 937
            -- upvalues: u88 (val), u98 (val), u115 (val), u107_2 (val), u119_2 (val), u49 (val), u154 (ref)
            u88.dispose()
            u98.dispose()
            u115.dispose()
            u107_2.dispose()
            u119_2.dispose()
            table.clear(u49)

            if u154 then
                u154()
            end
        end,
        _fetchOnlineFriendsAsync = function(a1)
            -- Line: 831
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), Requests (upval)
            -- upvalues: applyGetOnlineFriendsResponseBody (val), u11 (val)
            -- types: a1: boolean?
            local u12
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 == "" then
                local v2 = getLocalPlayerUserId()
                u12 = if not v2 then "" else tostring(v2)
            else
                u12 = v1
            end

            return ((Requests.GetOnlineFriends(u12, a1)):andThen(function(a1)
                -- Line: 834
                -- upvalues: applyGetOnlineFriendsResponseBody (upval), u11 (upval), u12 (val)
                local v1 = applyGetOnlineFriendsResponseBody(a1)
                u11.replaceItems({[u12] = v1})

                return a1 or {}
            end)):catch(function(a1) -- Line: 839
                error(a1)
            end)
        end,
        _getCachedFriendsPresences = function()
            -- Line: 844
            -- upvalues: FFlagPresenceRefetchTelemetryEnabled (upval), LocalUserIdStore (upval)
            -- upvalues: getLocalPlayerUserId (upval), u88 (val), u2 (val)
            local v1, v2

            if not FFlagPresenceRefetchTelemetryEnabled then
                return nil
            end

            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            v3 = u88.getCachedItem(v1).data(false)

            if v3 == nil then
                return nil
            end

            v2 = {}

            for k, v in pairs(v3) do
                if v then
                    table.insert(
                        v2,
                        {
                            id = v.id,
                            presence = u2.GetPresenceByUserId(
                                v.id,
                                {skipFetch = true}
                            ).data(false),
                        }
                    )
                end
            end

            return v2
        end,
        _getFetchedFriendIds = function()
            -- Line: 871
            -- upvalues: FFlagPresenceRefetchTelemetryEnabled (upval), LocalUserIdStore (upval)
            -- upvalues: getLocalPlayerUserId (upval), u88 (val), u115 (val)
            local v1, v2

            if not FFlagPresenceRefetchTelemetryEnabled then
                return nil
            end

            local v3 = LocalUserIdStore.getCurrentUserId(false)

            if v3 == "" then
                v2 = getLocalPlayerUserId()
                v1 = if not v2 then "" else tostring(v2)
            else
                v1 = v3
            end

            v3 = u88.getCachedItem(v1).data(false)
            v2 = u115.getCachedItem(v1).data(false)

            if v3 == nil and v2 == nil then
                return nil
            end

            local v4 = {}

            if v2 then
                for i, j in v2.friends do
                    v4[j.id] = true
                end
            end

            if v3 then
                for k, v in pairs(v3) do
                    if v then
                        v4[v.id] = true
                    end
                end
            end

            return v4
        end,
        _updateFriendsPresences = function(a1, a2, a3)
            -- Line: 899
            -- upvalues: normalizeStoredOnlineFriendRow (upval), normalizePresenceRawData (upval), u2 (val), u20 (val)
            -- upvalues: appendUserToAllFriends (val), u39 (val), u11 (val), LocalUserIdStore (upval)
            -- upvalues: getLocalPlayerUserId (upval)
            -- types: a1: table?, a2: table?, a3: string?
            local userId, v1, v2, v3, v4

            if not a1 then
                return
            end

            local v5 = a2 or {}
            local v6 = {}

            for k, v in pairs(a1) do
                userId = v.userId
                v1 = if userId then tostring(userId) else nil

                if v1 then
                    v2 = normalizeStoredOnlineFriendRow({id = v1, sortScore = v5[v1]})
                    v3 = normalizePresenceRawData(v)
                    v6[v1] = v2

                    u2.UpdateUserPresence(
                        v1,
                        v3,
                        {isUpdatedRealtime = true}
                    )

                    u20.replaceItem(v1, true)
                    appendUserToAllFriends(v1)
                    u39.replaceItem(v1, Enum.FriendStatus.Friend)
                end
            end

            local updateItem = u11.updateItem
            local v7 = LocalUserIdStore.getCurrentUserId(false)

            if v7 == "" then
                local v8 = getLocalPlayerUserId()
                v4 = if not v8 then "" else tostring(v8)
            else
                v4 = v7
            end

            updateItem(v4, v6)
        end,
        GetFriendshipStatus = function(a1, a2) -- Line: 708; upvalues: u107_2 (val); types: a1: string, a2: table?
            if a1 == "" then
                return nil
            end

            if a2 and a2.skipFetch then
                return u107_2.getCachedItem(a1)
            end

            return u107_2.getAndFetchItem(a1)
        end,
        UpdateFriendshipStatus = function(a1, a2) -- Line: 718; upvalues: u39 (val), UpdateIsFriendsWith (val); types: a1: string
            u39.replaceItem(a1, a2)
            UpdateIsFriendsWith(a1, a2 == Enum.FriendStatus.Friend)
        end,
        RefetchFriendshipStatus = function(a1) -- Line: 748; upvalues: u107_2 (val); types: a1: string
            if a1 == "" then
                return
            end

            u107_2.fetchItem(a1)
        end,
        RequestFriendship = function(a1, a2, a3, a4)
            -- Line: 755
            -- upvalues: Requests (upval), u39 (val), UpdateIsFriendsWith (val)
            -- types: a1: string, a2: string?, a3: table?, a4: function?
            return ((if not a3 then Requests.RequestFriendshipFromUserId(a1, a2, a4) else if not a3.isContact then Requests.RequestFriendshipFromUserId(a1, a2, a4) else Requests.RequestFriendshipFromContactId(a1, a4)):andThen(function()
                -- Line: 766
                -- upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                local FriendRequestSent = Enum.FriendStatus.FriendRequestSent
                u39.replaceItem(a1, FriendRequestSent)
                UpdateIsFriendsWith(a1, FriendRequestSent == Enum.FriendStatus.Friend)
            end)):catch(function(a1_2) -- Line: 769; upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                if (if type(a1_2) ~= "table" then nil else a1_2.firstErrorCode) ~= 5 then
                    error(a1_2)
                    return
                end

                local Friend = Enum.FriendStatus.Friend
                u39.replaceItem(a1, Friend)
                UpdateIsFriendsWith(a1, Friend == Enum.FriendStatus.Friend)
            end)
        end,
        AcceptFriendRequest = function(a1)
            -- Line: 784
            -- upvalues: Requests (upval), u39 (val), UpdateIsFriendsWith (val)
            -- types: a1: string
            return ((Requests.AcceptFriendRequestFromUserId(a1)):andThen(function()
                -- Line: 786
                -- upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                local Friend = Enum.FriendStatus.Friend
                u39.replaceItem(a1, Friend)
                UpdateIsFriendsWith(a1, Friend == Enum.FriendStatus.Friend)
            end)):catch(function(a1_2) -- Line: 789; upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                if (if type(a1_2) ~= "table" then nil else a1_2.firstErrorCode) ~= 5 then
                    error(a1_2)
                    return
                end

                local Friend = Enum.FriendStatus.Friend
                u39.replaceItem(a1, Friend)
                UpdateIsFriendsWith(a1, Friend == Enum.FriendStatus.Friend)
            end)
        end,
        DeclineFriendRequest = function(a1)
            -- Line: 802
            -- upvalues: Requests (upval), u39 (val), UpdateIsFriendsWith (val)
            -- types: a1: string
            return (Requests.DeclineFriendRequestFromUserId(a1)):andThen(function()
                -- Line: 803
                -- upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                local NotFriend = Enum.FriendStatus.NotFriend
                u39.replaceItem(a1, NotFriend)
                UpdateIsFriendsWith(a1, NotFriend == Enum.FriendStatus.Friend)
            end)
        end,
        Unfriend = function(a1)
            -- Line: 808
            -- upvalues: Requests (upval), u39 (val), UpdateIsFriendsWith (val)
            -- types: a1: string
            return (Requests.UnfriendTargetUserId(a1)):andThen(function()
                -- Line: 809
                -- upvalues: a1 (val), u39 (upval), UpdateIsFriendsWith (upval)
                local NotFriend = Enum.FriendStatus.NotFriend
                u39.replaceItem(a1, NotFriend)
                UpdateIsFriendsWith(a1, NotFriend == Enum.FriendStatus.Friend)
            end)
        end,
    }
end