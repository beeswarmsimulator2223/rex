-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRequests.createUnseenRequestsStore
-- Decompile time: 4.38 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

require(Parent.Signals)

local Requests = require(script.Parent.Requests)
require(script.Parent.FriendsRequestsStoreTypes)

local function resolveLocalUserId(a1) -- Line: 35; upvalues: LocalUserIdStore (val), getLocalPlayerUserId (val)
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
    -- Line: 44
    -- upvalues: createDataCache (val), createDataResolver (val), Requests (val), LocalUserIdStore (val)
    -- upvalues: getLocalPlayerUserId (val)
    local u1 = createDataCache()
    local u5 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u1,
        fetchFn = function(a1) -- Line: 51; upvalues: Requests (upval); types: a1: string
            return Requests.GetNewFriendRequestsCount():andThen(function(a1) -- Line: 52
                if a1 and a1.count then
                    return a1.count
                end

                return 0
            end)
        end,
    })

    return {
        getUnseenRequestCount = function(a1)
            -- Line: 72
            -- upvalues: LocalUserIdStore (upval), getLocalPlayerUserId (upval), u5 (val)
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
                return u5.getCachedItem(v1)
            end

            return u5.getAndFetchItem(v1)
        end,
        refetchUnseenRequestCount = function() -- Line: 68; upvalues: u5 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local fetchItem = u5.fetchItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            fetchItem(v1)
        end,
        clearUnseenRequest = function()
            -- Line: 62
            -- upvalues: Requests (upval), u1 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            return (Requests.ClearNewFriendRequests()):andThen(function()
                -- Line: 63
                -- upvalues: u1 (upval), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
                local v1
                local replaceItem = u1.replaceItem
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
        clearUnseenRequestCount = function() -- Line: 58; upvalues: u1 (val), LocalUserIdStore (upval), getLocalPlayerUserId (upval)
            local v1
            local replaceItem = u1.replaceItem
            local v2 = LocalUserIdStore.getCurrentUserId(false)

            if v2 == "" then
                local v3 = getLocalPlayerUserId()
                v1 = if not v3 then "" else tostring(v3)
            else
                v1 = v2
            end

            replaceItem(v1, 0)
        end,
        clear = function() -- Line: 82; upvalues: u5 (val)
            u5.clear()
        end,
        dispose = function() -- Line: 86; upvalues: u5 (val)
            u5.dispose()
        end,
    }
end