-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Following.createFollowingStore
-- Decompile time: 7.60 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local Requests = require(script.Parent.Requests)

require(script.Parent.FollowingStoreTypes)

local classifyFollowingError = require(script.Parent.classifyFollowingError)
game:DefineFastInt("FollowingStoreProcessDelaySec", 1)

local function getFIntFollowingStoreProcessDelaySec() -- Line: 35
    return game:GetFastInt("FollowingStoreProcessDelaySec")
end

local function normalizeId(a1) -- Line: 41
    if a1 == nil then
        return nil
    end

    return (tostring(a1))
end

return function()
    -- Line: 48
    -- upvalues: createDataCache (val), Requests (val), createDataResolver (val), Cryo (val), Promise (val)
    -- upvalues: classifyFollowingError (val)
    local u1 = createDataCache()
    local u3 = createDataCache()

    local function fetchFollowingExists(a1) -- Line: 58; upvalues: Requests (upval); types: a1: table
        return (Requests.GetFollowingExists(a1)):andThen(function(a1_2) -- Line: 59; upvalues: a1 (val)
            local userId, v1
            local followings = if not a1_2 then
                {}
            else
                if not a1_2.followings then {} else a1_2.followings
            local v2 = {}
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in followings, v4, v5 do
                userId = j.userId
                v1 = if userId ~= nil then tostring(userId) else nil

                if v1 then
                    v2[v1] = j.isFollowing == true
                    v3[v1] = j.isFollowed == true
                end
            end

            v4 = nil
            v5 = nil

            for k, n in a1, v4, v5 do
                if v2[n] == nil then
                    v2[n] = false
                end

                if v3[n] == nil then
                    v3[n] = false
                end
            end

            return {isFollowing = v2, isFollowed = v3}
        end)
    end

    local u13 = createDataResolver({
        requestBatchSize = 100,
        supportsMutations = true,
        cache = u1,
        queueProcessDelaySec = game:GetFastInt("FollowingStoreProcessDelaySec"),
        fetchFn = function(a1) -- Line: 96; upvalues: Cryo (upval), Requests (upval), u3 (val); types: a1: table
            local u5 = Cryo.Dictionary.keys(a1)
            return ((Requests.GetFollowingExists(u5)):andThen(function(a1) -- Line: 59; upvalues: u5 (val)
                local userId, v1
                local followings = if not a1 then
                    {}
                else
                    if not a1.followings then {} else a1.followings
                local v2 = {}
                local v3 = {}
                local v4 = nil
                local v5 = nil

                for i, j in followings, v4, v5 do
                    userId = j.userId
                    v1 = if userId ~= nil then tostring(userId) else nil

                    if v1 then
                        v2[v1] = j.isFollowing == true
                        v3[v1] = j.isFollowed == true
                    end
                end

                v4 = nil
                v5 = nil

                for k, n in u5, v4, v5 do
                    if v2[n] == nil then
                        v2[n] = false
                    end

                    if v3[n] == nil then
                        v3[n] = false
                    end
                end

                return {isFollowing = v2, isFollowed = v3}
            end)):andThen(function(a1) -- Line: 98; upvalues: u3 (upval); types: a1: table
                u3.replaceItems(a1.isFollowed)
                return a1.isFollowing
            end)
        end,
    })
    local u22 = createDataResolver({
        requestBatchSize = 100,
        supportsMutations = true,
        cache = u3,
        queueProcessDelaySec = game:GetFastInt("FollowingStoreProcessDelaySec"),
        fetchFn = function(a1) -- Line: 111; upvalues: Cryo (upval), Requests (upval), u1 (val); types: a1: table
            local u5 = Cryo.Dictionary.keys(a1)
            return ((Requests.GetFollowingExists(u5)):andThen(function(a1) -- Line: 59; upvalues: u5 (val)
                local userId, v1
                local followings = if not a1 then
                    {}
                else
                    if not a1.followings then {} else a1.followings
                local v2 = {}
                local v3 = {}
                local v4 = nil
                local v5 = nil

                for i, j in followings, v4, v5 do
                    userId = j.userId
                    v1 = if userId ~= nil then tostring(userId) else nil

                    if v1 then
                        v2[v1] = j.isFollowing == true
                        v3[v1] = j.isFollowed == true
                    end
                end

                v4 = nil
                v5 = nil

                for k, n in u5, v4, v5 do
                    if v2[n] == nil then
                        v2[n] = false
                    end

                    if v3[n] == nil then
                        v3[n] = false
                    end
                end

                return {isFollowing = v2, isFollowed = v3}
            end)):andThen(function(a1) -- Line: 113; upvalues: u1 (upval); types: a1: table
                u1.replaceItems(a1.isFollowing)
                return a1.isFollowed
            end)
        end,
    })
    local getOptimisticCachedItem = u13.getOptimisticCachedItem
    local getOptimisticAndFetchItem = u13.getOptimisticAndFetchItem
    local getOptimisticCachedItem_2 = u22.getOptimisticCachedItem
    local getOptimisticAndFetchItem_2 = u22.getOptimisticAndFetchItem

    local function writeFollowing(a1, a2, a3, a4)
        -- Line: 147
        -- upvalues: u13 (val), Promise (upval), classifyFollowingError (upval)
        -- types: a2: boolean, a3: function
        u13.setMutation(a1, a2)
        return (a3(a1, a4)):andThen(
            function() -- Line: 155; upvalues: u13 (upval), a1 (val), a2 (val)
                u13.commitMutation(a1)
                return {type = "success", isFollowing = a2}
            end,
            function(a1_2)
                -- Line: 158
                -- upvalues: u13 (upval), a1 (val), Promise (upval), classifyFollowingError (upval)
                u13.clearMutation(a1)
                return Promise.reject(classifyFollowingError(a1_2))
            end
        )
    end

    return {
        GetIsFollowing = function(a1, a2)
            -- Line: 127
            -- upvalues: getOptimisticCachedItem (val), u22 (val), getOptimisticAndFetchItem (val)
            -- types: a2: table?
            if a2 and a2.skipFetch then
                return getOptimisticCachedItem(a1)
            end

            if u22.isRequestInQueueOrInFlight(a1) then
                return getOptimisticCachedItem(a1)
            end

            return getOptimisticAndFetchItem(a1)
        end,
        GetIsFollowed = function(a1, a2)
            -- Line: 137
            -- upvalues: getOptimisticCachedItem_2 (val), u13 (val), getOptimisticAndFetchItem_2 (val)
            -- types: a2: table?
            if a2 and a2.skipFetch then
                return getOptimisticCachedItem_2(a1)
            end

            if u13.isRequestInQueueOrInFlight(a1) then
                return getOptimisticCachedItem_2(a1)
            end

            return getOptimisticAndFetchItem_2(a1)
        end,
        Follow = function(a1, a2) -- Line: 164; upvalues: writeFollowing (val), Requests (upval)
            return writeFollowing(a1, true, Requests.FollowUser, a2)
        end,
        Unfollow = function(a1, a2) -- Line: 168; upvalues: writeFollowing (val), Requests (upval)
            return writeFollowing(a1, false, Requests.UnfollowUser, a2)
        end,
        clear = function() -- Line: 172; upvalues: u13 (val), u22 (val)
            u13.clear()
            u22.clear()
        end,
        dispose = function() -- Line: 177; upvalues: u13 (val), u22 (val)
            u13.dispose()
            u22.dispose()
        end,
    }
end