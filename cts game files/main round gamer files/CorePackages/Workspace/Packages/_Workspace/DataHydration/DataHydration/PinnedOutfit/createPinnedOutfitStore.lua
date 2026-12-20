-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PinnedOutfit.createPinnedOutfitStore
-- Decompile time: 7.51 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local fetchPinnedOutfit = require(script.Parent.fetchPinnedOutfit)
local pinOutfit = require(script.Parent.pinOutfit)

require(script.Parent.PinnedOutfitStoreTypes)

local unpinOutfit = require(script.Parent.unpinOutfit)
local getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId

return function(a1)
    -- Line: 33
    -- upvalues: createDataCache (val), createDataResolver (val), fetchPinnedOutfit (val), getLocalPlayerUserId (val)
    -- upvalues: Promise (val), Cryo (val), pinOutfit (val), unpinOutfit (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u5 = createDataCache()
    local u11 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        supportsMutations = true,
        ignoreResponsesAfterTimeout = true,
        cache = u5,
        onClear = function() -- Line: 48; upvalues: u3 (ref)
            local v1 = u3
            u3 = {}

            for i, j in v1 do
                if j.promise ~= nil then
                    j.promise:cancel()
                end
            end
        end,
        fetchFn = function(a1) -- Line: 57; upvalues: fetchPinnedOutfit (upval), u2 (val); types: a1: string
            return fetchPinnedOutfit(a1, u2)
        end,
    })

    local function writePinnedOutfit(a1, a2, a3)
        -- Line: 62
        -- upvalues: getLocalPlayerUserId (upval), u3 (ref), Promise (upval), u11 (val), Cryo (upval), u5 (val)
        -- types: a1: string, a2: string?, a3: function
        local u4 = getLocalPlayerUserId()
        local v1 = u3[a1]

        if v1 ~= nil and v1.userId == u4 then
            return Promise.reject("A pinned outfit write is already in flight for this universe")
        end

        if v1 ~= nil and v1.promise ~= nil then
            v1.promise:cancel()
        end

        local u18 = {userId = u4}
        u3[a1] = u18

        local function isCurrent()
            -- Line: 79
            -- upvalues: u3 (upval), a1 (val), u18 (val), getLocalPlayerUserId (upval), u4 (val)
            local v1 = false

            if u3[a1] == u18 then
                v1 = getLocalPlayerUserId() == u4
            end

            return v1
        end

        local function release() -- Line: 84; upvalues: u3 (upval), a1 (val), u18 (val), u11 (upval)
            if u3[a1] == u18 then
                u3[a1] = nil
                u11.clearMutation(a1)
            end
        end

        local function rollBack()
            -- Line: 92
            -- upvalues: u3 (upval), a1 (val), u18 (val), getLocalPlayerUserId (upval), u4 (val), u11 (upval)
            local v1 = false

            if u3[a1] == u18 then
                v1 = getLocalPlayerUserId() == u4
            end

            if u3[a1] == u18 then
                u3[a1] = nil
                u11.clearMutation(a1)
            end

            if v1 then
                u11.refetchItem(a1)
            end
        end

        local setMutation = u11.setMutation
        local v2 = {}
        local None = if a2 == nil then Cryo.None else a2
        v2.outfitId = None

        setMutation(a1, v2)

        local v3 = (Promise.try(a3)):andThen(
            function()
                -- Line: 103
                -- upvalues: u3 (upval), a1 (val), u18 (val), getLocalPlayerUserId (upval), u4 (val), u5 (upval)
                -- upvalues: a2 (val), u11 (upval)
                local v1 = false

                if u3[a1] == u18 then
                    v1 = getLocalPlayerUserId() == u4
                end

                if v1 then
                    u5.replaceItem(
                        a1,
                        {outfitId = a2}
                    )

                    if u11.isRequestInQueueOrInFlight(a1) then
                        u11.refetchItem(a1)
                    end
                end

                if u3[a1] == u18 then
                    u3[a1] = nil
                    u11.clearMutation(a1)
                end

                return nil
            end,
            function(a1_2)
                -- Line: 116
                -- upvalues: u3 (upval), a1 (val), u18 (val), getLocalPlayerUserId (upval), u4 (val), u11 (upval)
                -- upvalues: Promise (upval)
                local v1 = false

                if u3[a1] == u18 then
                    v1 = getLocalPlayerUserId() == u4
                end

                if u3[a1] == u18 then
                    u3[a1] = nil
                    u11.clearMutation(a1)
                end

                if v1 then
                    u11.refetchItem(a1)
                end

                return Promise.reject(a1_2)
            end
        )
        u18.promise = v3

        v3:finally(function(a1_2)
            -- Line: 123
            -- upvalues: Promise (upval), u3 (upval), a1 (val), u18 (val), getLocalPlayerUserId (upval), u4 (val)
            -- upvalues: u11 (upval)
            if a1_2 == Promise.Status.Cancelled then
                local v1 = false

                if u3[a1] == u18 then
                    v1 = getLocalPlayerUserId() == u4
                end

                if u3[a1] == u18 then
                    u3[a1] = nil
                    u11.clearMutation(a1)
                end

                if v1 then
                    u11.refetchItem(a1)
                end
            end
        end)

        return v3
    end

    return {
        getAndFetchPinnedOutfit = function(a1) -- Line: 132; upvalues: u11 (val); types: a1: string
            return (u11.getOptimisticAndFetchItem(a1))
        end,
        pinOutfit = function(a1, a2)
            -- Line: 136
            -- upvalues: writePinnedOutfit (val), pinOutfit (upval), u2 (val)
            -- types: a1: string, a2: string
            return writePinnedOutfit(
                a1,
                a2,
                function() -- Line: 137; upvalues: pinOutfit (upval), a1 (val), a2 (val), u2 (upval)
                    return pinOutfit(a1, a2, u2)
                end
            )
        end,
        unpinOutfit = function(a1, a2)
            -- Line: 141
            -- upvalues: writePinnedOutfit (val), unpinOutfit (upval), u2 (val)
            -- types: a1: string, a2: string
            return writePinnedOutfit(
                a1,
                nil,
                function() -- Line: 142; upvalues: unpinOutfit (upval), a1 (val), a2 (val), u2 (upval)
                    return unpinOutfit(a1, a2, u2)
                end
            )
        end,
        clear = u11.clear,
        dispose = u11.dispose,
    }
end