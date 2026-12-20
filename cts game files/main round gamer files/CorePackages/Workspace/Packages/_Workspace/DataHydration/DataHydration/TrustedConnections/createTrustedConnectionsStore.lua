-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.createTrustedConnectionsStore
-- Decompile time: 33.64 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local Promise = require(Parent.Promise)
local Cryo = require(Parent.Cryo)
local Requests = require(DataHydration.TrustedConnections.Requests)
local TrustedConnectionStatus = require(DataHydration.TrustedConnections.Enums.TrustedConnectionStatus)
local createTrustedConnectionEventListener = require(DataHydration.TrustedConnections.createTrustedConnectionEventListener)
local createFriendshipEventListener = require(DataHydration.TrustedConnections.createFriendshipEventListener)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local mergeListsWithoutDuplicates = require(DataHydration.DataHydrationUtils).mergeListsWithoutDuplicates
local FFlagConnectionManagementChips = require(Parent.SharedFlags).FFlagConnectionManagementChips
local FFlagAddFriendsPageTrustedFriendRequestSection = require(Parent.SharedFlags).FFlagAddFriendsPageTrustedFriendRequestSection
local FIntTrustedFriendRequestsPageSize = require(Parent.SharedFlags).FIntTrustedFriendRequestsPageSize
local FFlagProfileTFCardUseQrScanContext = require(Parent.SharedFlags).FFlagProfileTFCardUseQrScanContext
local FFlagTrustedFriendCandidatesSection = require(Parent.SharedFlags).FFlagTrustedFriendCandidatesSection
local u71 = game:DefineFastInt("TrustedConnectionsStoreDataTtlSec", 0)

game:DefineFastInt("TrustedConnectionsStoreProcessDelaySec", 1)

local function v1() -- Line: 100
    return game:GetFastInt("TrustedConnectionsStoreProcessDelaySec")
end

game:DefineFastInt("TrustedConnectionsStoreIncomingRequestsProcessDelaySec", 0)

local function v2() -- Line: 105
    return game:GetFastInt("TrustedConnectionsStoreIncomingRequestsProcessDelaySec")
end

local u91 = game:DefineFastInt("TrustedFriendCandidatesPageSize", 20)
local u97 = game:DefineFastInt("TrustedFriendCandidatesMaxReadsPerFetch", 5)
local u98 = {
    None = TrustedConnectionStatus.Friends,
    RequestSent = TrustedConnectionStatus.RequestSent,
    RequestReceived = TrustedConnectionStatus.RequestReceived,
}

return function()
    -- Line: 121
    -- upvalues: u71 (val), createDataCache (val), FFlagConnectionManagementChips (val)
    -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (val), FFlagTrustedFriendCandidatesSection (val)
    -- upvalues: getLocalPlayerUserId (val), mergeListsWithoutDuplicates (val), Cryo (val), createDataResolver (val)
    -- upvalues: Requests (val), createTrustedConnectionEventListener (val), TrustedConnectionStatus (val)
    -- upvalues: createFriendshipEventListener (val), Promise (val), FIntTrustedFriendRequestsPageSize (val), u91 (val)
    -- upvalues: u98 (val), u97 (val), FFlagProfileTFCardUseQrScanContext (val)
    local fetchTrustedFriendCandidatesPage, v1
    local u7 = createDataCache(if not (u71 > 0) then (1 / 0) else u71)
    local u10 = createDataCache(v1)
    local u15 = if not FFlagConnectionManagementChips then nil else createDataCache(v1)
    local u21 = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else createDataCache(v1)
    local u27 = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else createDataCache(v1)
    local u28 = false
    local u34 = if not FFlagTrustedFriendCandidatesSection then nil else createDataCache(v1)
    local u37 = if not FFlagTrustedFriendCandidatesSection then nil else false
    local u47 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function(a1)
            -- Line: 142
            -- upvalues: getLocalPlayerUserId (upval), u21 (val), mergeListsWithoutDuplicates (upval), u27 (val)
            -- types: a1: string
            local v1 = tostring((getLocalPlayerUserId()))
            local v2 = u21.getItem(v1).data(false)

            if not v2 then
                return
            end

            local requests = v2.requests

            if not requests then
                return
            end

            local v3 = mergeListsWithoutDuplicates(
                {{isUnseen = true, id = a1}},
                requests,
                "id"
            )

            if #v3 == #requests then
                return
            end

            u21.replaceItem(
                v1,
                {
                    requests = v3,
                    nextPageCursor = v2.nextPageCursor,
                    hasMore = v2.hasMore,
                }
            )

            local v4 = u27.getItem(v1).data(false)

            if v4 then
                u27.replaceItem(v1, (math.max(v4 + 1, 0)))
            end
        end
    local u52 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function(a1)
            -- Line: 176
            -- upvalues: getLocalPlayerUserId (upval), u21 (val), Cryo (upval), u27 (val)
            -- types: a1: string
            local v1 = tostring((getLocalPlayerUserId()))
            local v2 = u21.getItem(v1).data(false)

            if not v2 then
                return
            end

            local requests = v2.requests

            if not requests then
                return
            end

            local v3 = Cryo.List.filter(
                requests,
                function(a1_2) -- Line: 187; upvalues: a1 (val)
                    return a1_2.id ~= a1
                end
            )

            if #v3 == #requests then
                return
            end

            u21.replaceItem(
                v1,
                {
                    requests = v3,
                    nextPageCursor = v2.nextPageCursor,
                    hasMore = v2.hasMore,
                }
            )

            local v4 = u27.getItem(v1).data(false)

            if v4 then
                u27.replaceItem(v1, (math.max(v4 - 1, 0)))
            end
        end
    local u59 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        function(a1)
            -- Line: 208
            -- upvalues: getLocalPlayerUserId (upval), u34 (val), Cryo (upval)
            -- types: a1: string
            local v1 = tostring((getLocalPlayerUserId()))
            local v2 = u34.getItem(v1).data(false)

            if not v2 then
                return
            end

            local v3 = Cryo.List.filter(
                v2.candidates,
                function(a1_2) -- Line: 215; upvalues: a1 (val)
                    return a1_2.id ~= a1
                end
            )

            if #v3 == #v2.candidates then
                return
            end

            u34.replaceItem(
                v1,
                {
                    candidates = v3,
                    nextPageCursor = v2.nextPageCursor,
                    hasMore = v2.hasMore,
                }
            )
        end
    local u78 = if not FFlagConnectionManagementChips then
        nil
    else
        createDataResolver({
            supportsMultiGet = false,
            replaceItems = true,
            cache = u15,
            queueProcessDelaySec = game:GetFastInt("TrustedConnectionsStoreProcessDelaySec"),
            fetchFn = function(a1) -- Line: 237; upvalues: Requests (upval), Cryo (upval); types: a1: string
                return (Requests.GetUserTrustedConnections(a1)):andThen(function(a1)
                    -- Line: 238
                    -- upvalues: Cryo (upval)
                    return Cryo.List.map(
                        a1.PageItems or {},
                        function(a1) -- Line: 240
                            return {id = tostring(a1.id)}
                        end
                    )
                end)
            end,
        })
    local u106 = createTrustedConnectionEventListener(function(a1, a2)
        -- Line: 251
        -- upvalues: u7 (val), u10 (val), TrustedConnectionStatus (upval)
        -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u47 (val)
        -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u59 (val), FFlagConnectionManagementChips (upval)
        -- upvalues: getLocalPlayerUserId (upval), u78 (val)
        -- types: a1: string
        u7.updateItems({[a1] = a2})

        local updateItems_2 = u10.updateItems
        local v1 = {}
        v1[a1] = a2 == TrustedConnectionStatus.TrustedFriends

        updateItems_2(v1)

        if FFlagAddFriendsPageTrustedFriendRequestSection and a2 == TrustedConnectionStatus.RequestReceived then
            u47(a1)
        end

        if FFlagTrustedFriendCandidatesSection and a2 == TrustedConnectionStatus.TrustedFriends then
            u59(a1)
        end

        if FFlagConnectionManagementChips then
            local v2 = getLocalPlayerUserId()

            if v2 then
                u78.fetchItem((tostring(v2)))
            end
        end
    end)
    local u114 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        createFriendshipEventListener(function(a1, a2)
            -- Line: 283
            -- upvalues: u7 (val), u10 (val), TrustedConnectionStatus (upval), u52 (val)
            -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u59 (val)
            -- types: a1: string
            u7.updateItems({[a1] = a2})

            local updateItems_2 = u10.updateItems
            local v1 = {}
            v1[a1] = a2 == TrustedConnectionStatus.TrustedFriends

            updateItems_2(v1)

            if a2 == TrustedConnectionStatus.NotFriends then
                u52(a1)

                if FFlagTrustedFriendCandidatesSection then
                    u59(a1)
                end
            end
        end)
    local u124 = createDataResolver({
        cache = u10,
        queueProcessDelaySec = game:GetFastInt("TrustedConnectionsStoreProcessDelaySec"),
        fetchFn = function(a1) -- Line: 305; upvalues: Cryo (upval), Requests (upval); types: a1: table
            local u5 = Cryo.Dictionary.keys(a1)
            return (Requests.MultiGetUsersAreTrustedConnections(u5)):andThen(function(a1)
                -- Line: 307
                -- upvalues: Cryo (upval), u5 (val)
                local u7 = Cryo.List.foldLeft(
                    a1,
                    function(a1, a2) -- Line: 308
                        a1[(tostring(a2))] = true
                        return a1
                    end,
                    {}
                )
                return Cryo.List.foldLeft(
                    u5,
                    function(a1, a2) -- Line: 313; upvalues: u7 (val)
                        local v1 = tostring(a2)
                        a1[v1] = u7[a2] or false

                        return a1
                    end,
                    {}
                )
            end)
        end,
    })
    local u134 = createDataResolver({
        cache = u7,
        queueProcessDelaySec = game:GetFastInt("TrustedConnectionsStoreProcessDelaySec"),
        fetchFn = function(a1) -- Line: 324; upvalues: Cryo (upval), Requests (upval), Promise (upval); types: a1: table
            local v1 = Cryo.Dictionary.keys(a1)
            local v2 = Cryo.List.foldLeft(
                v1,
                function(a1, a2) -- Line: 326; upvalues: Requests (upval)
                    table.insert(
                        a1,
                        ((Requests.GetUserTrustedConnectionStatus(a2)):andThen(function(a1)
                            -- Line: 330
                            -- upvalues: a2 (val)
                            return {[a2] = a1}
                        end))
                    )
                    return a1
                end,
                {}
            )

            return (Promise.all(v2)):andThen(function(a1) -- Line: 337; upvalues: Cryo (upval)
                return Cryo.Dictionary.join(table.unpack(a1))
            end)
        end,
    })
    local u156 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        createDataResolver({
            supportsMultiGet = false,
            replaceItems = true,
            cache = u21,
            queueProcessDelaySec = game:GetFastInt("TrustedConnectionsStoreIncomingRequestsProcessDelaySec"),
            fetchFn = function(a1, a2)
                -- Line: 349
                -- upvalues: u28 (ref), Requests (upval), FIntTrustedFriendRequestsPageSize (upval), Cryo (upval)
                -- upvalues: mergeListsWithoutDuplicates (upval)
                -- types: a1: string
                local u6 = if not u28 then a2.data(false) else nil
                u28 = false
                local nextPageCursor = if not u6 then nil else u6.nextPageCursor

                return (Requests.GetTrustedFriendRequests(nextPageCursor, FIntTrustedFriendRequestsPageSize)):andThen(function(a1)
                    -- Line: 356
                    -- upvalues: Cryo (upval), u6 (val), mergeListsWithoutDuplicates (upval)
                    local v1 = (if not a1 then nil else a1.data) or {}
                    local v2 = Cryo.List.map(
                        v1,
                        function(a1) -- Line: 358
                            return {id = tostring(a1.senderId), isUnseen = a1.isUnseen}
                        end
                    )
                    local requests = if not u6 then nil else u6.requests
                    local nextPageCursor = if not a1 then nil else a1.nextPageCursor

                    return {
                        requests = mergeListsWithoutDuplicates(requests, v2, "id"),
                        nextPageCursor = nextPageCursor,
                        hasMore = nextPageCursor ~= nil,
                    }
                end)
            end,
        })
    local u172 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        createDataResolver({
            supportsMultiGet = false,
            replaceItems = true,
            cache = u27,
            queueProcessDelaySec = game:GetFastInt("TrustedConnectionsStoreIncomingRequestsProcessDelaySec"),
            fetchFn = function(a1) -- Line: 385; upvalues: Requests (upval); types: a1: string
                return Requests.GetTrustedFriendRequestsCount():andThen(function(a1) -- Line: 386
                    if a1 then
                        return a1.count
                    end

                    return 0
                end)
            end,
        })

    function fetchTrustedFriendCandidatesPage(a1, a2)
        -- Line: 393
        -- upvalues: Requests (upval), u91 (upval), u98 (upval), fetchTrustedFriendCandidatesPage (val)
        -- types: a1: string?, a2: number
        return (Requests.GetTrustedFriendCandidates(a1, u91)):andThen(function(a1)
            -- Line: 395
            -- upvalues: u98 (upval), a2 (val), fetchTrustedFriendCandidatesPage (upval)
            local v1
            local PageItems = if not a1 then {} else if not a1.PageItems then {} else a1.PageItems
            local NextCursor = if not a1 then nil else a1.NextCursor
            local v2 = {}
            local v3 = {}

            for i, j in PageItems do
                v1 = tostring(j.userId)
                table.insert(
                    v2,
                    {id = v1}
                )

                v3[v1] = u98[j.state]
            end

            if #v2 == 0 and NextCursor ~= nil and a2 > 1 then
                return fetchTrustedFriendCandidatesPage(NextCursor, a2 - 1)
            end

            return {candidates = v2, statuses = v3, nextPageCursor = NextCursor}
        end)
    end

    local function applyTrustedFriendCandidatesPage(a1, a2)
        -- Line: 422
        -- upvalues: u7 (val), mergeListsWithoutDuplicates (upval)
        -- types: a1: table, a2: table?
        u7.updateItems(a1.statuses)
        return {
            candidates = mergeListsWithoutDuplicates(if not a2 then nil else a2.candidates, a1.candidates, "id"),
            nextPageCursor = a1.nextPageCursor,
            hasMore = a1.nextPageCursor ~= nil,
        }
    end

    local u195 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        createDataResolver({
            supportsMultiGet = false,
            replaceItems = true,
            cache = u34,
            fetchFn = function(a1, a2)
                -- Line: 442
                -- upvalues: u37 (ref), u97 (upval), Requests (upval), u91 (upval), u98 (upval)
                -- upvalues: fetchTrustedFriendCandidatesPage (val), applyTrustedFriendCandidatesPage (val)
                -- types: a1: string
                local u2 = u37
                u37 = false
                local v1 = if not u2 then a2.data(false) else nil
                local nextPageCursor = if not v1 then nil else v1.nextPageCursor
                local u11 = u97

                return ((Requests.GetTrustedFriendCandidates(nextPageCursor, u91)):andThen(function(a1)
                    -- Line: 395
                    -- upvalues: u98 (upval), u11 (val), fetchTrustedFriendCandidatesPage (upval)
                    local v1
                    local PageItems = if not a1 then
                        {}
                    else
                        if not a1.PageItems then {} else a1.PageItems
                    local NextCursor = if not a1 then nil else a1.NextCursor
                    local v2 = {}
                    local v3 = {}

                    for i, j in PageItems do
                        v1 = tostring(j.userId)
                        table.insert(
                            v2,
                            {id = v1}
                        )

                        v3[v1] = u98[j.state]
                    end

                    if #v2 == 0 and NextCursor ~= nil and u11 > 1 then
                        return fetchTrustedFriendCandidatesPage(NextCursor, u11 - 1)
                    end

                    return {candidates = v2, statuses = v3, nextPageCursor = NextCursor}
                end)):andThen(function(a1)
                    -- Line: 450
                    -- upvalues: u2 (val), a2 (val), applyTrustedFriendCandidatesPage (upval)
                    -- types: a1: table
                    return (applyTrustedFriendCandidatesPage(a1, if not u2 then a2.data(false) else nil))
                end)
            end,
        })
    local v2 = if not FFlagConnectionManagementChips then
        nil
    else
        function() -- Line: 469; upvalues: getLocalPlayerUserId (upval), u78 (val)
            return u78.getAndFetchItem((tostring((getLocalPlayerUserId()))))
        end
    local u216 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function() -- Line: 476; upvalues: getLocalPlayerUserId (upval), u172 (val)
            u172.fetchItem((tostring((getLocalPlayerUserId()))))
        end
    local v3 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function(a1) -- Line: 483; upvalues: u216 (val), getLocalPlayerUserId (upval), u172 (val); types: a1: table?
            if a1 and a1.forceFetch then
                u216()
            end

            return u172.getAndFetchItem((tostring((getLocalPlayerUserId()))))
        end
    local v4 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function() -- Line: 494; upvalues: getLocalPlayerUserId (upval), u21 (val), u156 (val)
            local v1 = tostring((getLocalPlayerUserId()))
            local v2 = u21.getItem(v1).data(false)

            if v2 and not v2.hasMore then
                return
            end

            u156.fetchItem(v1)
        end
    local u247 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function() -- Line: 505; upvalues: u28 (ref), getLocalPlayerUserId (upval), u156 (val)
            u28 = true
            u156.fetchItem((tostring((getLocalPlayerUserId()))))
        end
    local v5 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function(a1) -- Line: 514; upvalues: u247 (val), getLocalPlayerUserId (upval), u156 (val); types: a1: table?
            if a1 and a1.forceFetch then
                u247()
            end

            return u156.getAndFetchItem((tostring((getLocalPlayerUserId()))))
        end
    local u269 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        function() -- Line: 525; upvalues: u37 (ref), getLocalPlayerUserId (upval), u195 (val)
            u37 = true
            u195.refetchItem((tostring((getLocalPlayerUserId()))))
        end
    local v6 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        function(a1) -- Line: 535; upvalues: u269 (val), getLocalPlayerUserId (upval), u195 (val); types: a1: table?
            if a1 and a1.forceFetch then
                u269()
            end

            return u195.getAndFetchItem((tostring((getLocalPlayerUserId()))))
        end
    local v7 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        function() -- Line: 546; upvalues: getLocalPlayerUserId (upval), u34 (val), u195 (val)
            local v1 = tostring((getLocalPlayerUserId()))
            local v2 = u34.getItem(v1).data(false)

            if v2 and not v2.hasMore then
                return
            end

            u195.fetchItem(v1)
        end
    local v8 = if not FFlagTrustedFriendCandidatesSection then
        nil
    else
        function(a1) -- Line: 558; upvalues: u134 (val); types: a1: string
            return u134.refetchItem(a1)
        end
    local v9 = if not FFlagAddFriendsPageTrustedFriendRequestSection then
        nil
    else
        function()
            -- Line: 614
            -- upvalues: Requests (upval), getLocalPlayerUserId (upval), u21 (val), u27 (val)
            -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u134 (val)
            return (Requests.PostUserIgnoreAllTrustedFriendRequests()):andThen(function()
                -- Line: 615
                -- upvalues: getLocalPlayerUserId (upval), u21 (upval), u27 (upval)
                -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u134 (upval)
                local v1 = tostring((getLocalPlayerUserId()))
                u21.replaceItem(
                    v1,
                    {hasMore = false, requests = {}}
                )

                u27.replaceItem(v1, 0)

                if FFlagTrustedFriendCandidatesSection then
                    u134.clear()
                end
            end)
        end

    return {
        getStatus = function(a1) -- Line: 460; upvalues: u134 (val); types: a1: string
            return u134.getAndFetchItem(a1)
        end,
        getIsTrustedConnection = function(a1) -- Line: 464; upvalues: u124 (val); types: a1: string
            return u124.getAndFetchItem(a1)
        end,
        getUserTrustedConnections = if not FFlagConnectionManagementChips then nil else v2,
        getTrustedFriendRequests = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else v5,
        getTrustedFriendRequestsCount = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else v3,
        loadMoreTrustedFriendRequests = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else v4,
        refetchTrustedFriendRequests = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else u247,
        refetchTrustedFriendRequestsCount = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else u216,
        getTrustedFriendCandidates = if not FFlagTrustedFriendCandidatesSection then nil else v6,
        loadMoreTrustedFriendCandidates = if not FFlagTrustedFriendCandidatesSection then nil else v7,
        refetchTrustedFriendCandidates = if not FFlagTrustedFriendCandidatesSection then nil else u269,
        refetchStatus = if not FFlagTrustedFriendCandidatesSection then nil else v8,
        sendTrustedConnectionRequest = function(a1, a2)
            -- Line: 563
            -- upvalues: Requests (upval), FFlagProfileTFCardUseQrScanContext (upval), Promise (upval), u7 (val)
            -- upvalues: TrustedConnectionStatus (upval)
            -- types: a1: string, a2: string?
            return (Requests.PostUserSendTrustedConnectionRequest(a1, a2)):andThen(function(a1_2)
                -- Line: 564
                -- upvalues: FFlagProfileTFCardUseQrScanContext (upval), Promise (upval), u7 (upval), a1 (val)
                -- upvalues: TrustedConnectionStatus (upval)
                if FFlagProfileTFCardUseQrScanContext
                    and a1_2
                    and a1_2.responseBody
                    and a1_2.responseBody.success == false then
                    return Promise.reject("Trusted connection request was not sent")
                end

                local updateItems = u7.updateItems
                local v1 = {}
                v1[a1] = TrustedConnectionStatus.RequestSent

                updateItems(v1)

                return nil
            end)
        end,
        acceptTrustedConnectionRequest = function(a1)
            -- Line: 581
            -- upvalues: Requests (upval), u7 (val), TrustedConnectionStatus (upval), u10 (val)
            -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u52 (val)
            -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u59 (val)
            -- types: a1: string
            return (Requests.PostUserAcceptTrustedConnectionRequest(a1)):andThen(function()
                -- Line: 582
                -- upvalues: u7 (upval), a1 (val), TrustedConnectionStatus (upval), u10 (upval)
                -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u52 (upval)
                -- upvalues: FFlagTrustedFriendCandidatesSection (upval), u59 (upval)
                local updateItems = u7.updateItems
                local v1 = {}
                v1[a1] = TrustedConnectionStatus.TrustedFriends

                updateItems(v1)
                u10.updateItems({[a1] = true})

                if FFlagAddFriendsPageTrustedFriendRequestSection then
                    u52(a1)
                end

                if FFlagTrustedFriendCandidatesSection then
                    u59(a1)
                end
            end)
        end,
        ignoreTrustedConnectionRequest = function(a1)
            -- Line: 601
            -- upvalues: Requests (upval), u7 (val), TrustedConnectionStatus (upval)
            -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u52 (val)
            -- types: a1: string
            return (Requests.PostUserIgnoreTrustedConnectionRequest(a1)):andThen(function()
                -- Line: 602
                -- upvalues: u7 (upval), a1 (val), TrustedConnectionStatus (upval)
                -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u52 (upval)
                local updateItems = u7.updateItems
                local v1 = {}
                v1[a1] = TrustedConnectionStatus.RequestIgnored

                updateItems(v1)

                if FFlagAddFriendsPageTrustedFriendRequestSection then
                    u52(a1)
                end
            end)
        end,
        ignoreAllTrustedFriendRequests = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else v9,
        removeTrustedConnectionRequest = function(a1)
            -- Line: 632
            -- upvalues: Requests (upval), u7 (val), TrustedConnectionStatus (upval), u10 (val)
            -- types: a1: string
            return (Requests.PostUserRemoveTrustedConnection(a1)):andThen(function()
                -- Line: 633
                -- upvalues: u7 (upval), a1 (val), TrustedConnectionStatus (upval), u10 (upval)
                local updateItems = u7.updateItems
                local v1 = {}
                v1[a1] = TrustedConnectionStatus.RequestReceived

                updateItems(v1)
                u10.updateItems({[a1] = false})
            end)
        end,
        createTrustedFriendLink = function(a1) -- Line: 644; upvalues: Requests (upval); types: a1: string
            return Requests.PostUserCreateTrustedFriendLink(a1)
        end,
        validateTrustedFriendLink = function(a1, a2) -- Line: 648; upvalues: Requests (upval); types: a1: string, a2: table
            return Requests.PostUserValidateTrustedFriendLink(a1, a2)
        end,
        addTrustedFriendFromLink = function(a1, a2) -- Line: 652; upvalues: Requests (upval); types: a1: string, a2: table
            return Requests.PostUserAddTrustedFriendFromLink(a1, a2)
        end,
        clear = function()
            -- Line: 656
            -- upvalues: u7 (val), u10 (val), u124 (val), u134 (val), FFlagConnectionManagementChips (upval), u15 (val)
            -- upvalues: u78 (val), FFlagAddFriendsPageTrustedFriendRequestSection (upval), u21 (val), u156 (val)
            -- upvalues: u27 (val), u172 (val), FFlagTrustedFriendCandidatesSection (upval), u34 (val), u195 (val)
            u7.clear()
            u10.clear()
            u124.clear()
            u134.clear()

            if FFlagConnectionManagementChips then
                u15.clear()
                u78.clear()
            end

            if FFlagAddFriendsPageTrustedFriendRequestSection then
                u21.clear()
                u156.clear()
                u27.clear()
                u172.clear()
            end

            if FFlagTrustedFriendCandidatesSection then
                u34.clear()
                u195.clear()
            end
        end,
        dispose = function()
            -- Line: 680
            -- upvalues: u7 (val), u10 (val), u124 (val), u134 (val), u106 (val)
            -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval), u114 (val)
            -- upvalues: FFlagConnectionManagementChips (upval), u15 (val), u78 (val), u21 (val), u156 (val), u27 (val)
            -- upvalues: u172 (val), FFlagTrustedFriendCandidatesSection (upval), u34 (val), u195 (val)
            u7.dispose()
            u10.dispose()
            u124.dispose()
            u134.dispose()
            u106()

            if FFlagAddFriendsPageTrustedFriendRequestSection then
                u114()
            end

            if FFlagConnectionManagementChips then
                u15.dispose()
                u78.dispose()
            end

            if FFlagAddFriendsPageTrustedFriendRequestSection then
                u21.dispose()
                u156.dispose()
                u27.dispose()
                u172.dispose()
            end

            if FFlagTrustedFriendCandidatesSection then
                u34.dispose()
                u195.dispose()
            end
        end,
    }
end