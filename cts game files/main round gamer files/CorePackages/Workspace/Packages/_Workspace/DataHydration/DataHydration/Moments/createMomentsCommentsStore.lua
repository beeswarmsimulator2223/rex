-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsCommentsStore
-- Decompile time: 12.12 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)

require(Parent.MomentsTypes)

local Signals = require(Parent.Signals)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local DataHydrationTypes = require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)

require(script.Parent.MomentsStoreTypes)

return function(a1)
    -- Line: 23
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), Signals (val), DataHydrationTypes (val)
    -- upvalues: LocalUserIdStore (val), DataHydrationUtils (val)
    local v1, v2, v3
    local u4 = createDataCache()
    local u8 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u4,
        fetchFn = function(a1, a2) -- Line: 30; upvalues: Promise (upval); types: a1: string
            return Promise.reject("Moments comments V1 has no get-comment-by-id API")
        end,
    })
    local u10 = createDataCache()
    local u14, u15 = Signals.createSignal(0)

    local function normalizeOwnerId(a1) -- Line: 37
        if a1 ~= nil and a1 ~= "" then
            local v1 = tostring(a1)
            local v2 = tonumber(v1)

            if v2 ~= nil and v2 <= 0 then
                return ""
            end

            return v1
        end

        return ""
    end

    local function getGenerationAwareResult(a1, a2)
        -- Line: 46
        -- upvalues: u14 (val), DataHydrationTypes (upval)
        -- types: a2: number
        return {
            data = function(a1_2) -- Line: 48; upvalues: u14 (upval), a2 (val), a1 (val)
                if (u14(a1_2)) ~= a2 then
                    return nil
                end

                return a1.data(a1_2)
            end,
            status = function(a1_2) -- Line: 54; upvalues: u14 (upval), a2 (val), DataHydrationTypes (upval), a1 (val)
                if (u14(a1_2)) ~= a2 then
                    return DataHydrationTypes.DataStatus.NotReady
                end

                return a1.status(a1_2)
            end,
        }
    end

    local function clearCaches() -- Line: 63; upvalues: u8 (val), u10 (val)
        u8.clear()
        u10.clear()
    end

    local function invalidate() -- Line: 68; upvalues: u8 (val), u10 (val), u15 (val), u14 (val)
        u8.clear()
        u10.clear()
        u15(u14(false) + 1)
    end

    local v4 = LocalUserIdStore.getCurrentUserId(false)

    if v4 == nil then
        v1 = ""
    elseif v4 ~= "" then
        v2 = tostring(v4)
        v3 = tonumber(v2)
        v1 = if v3 == nil then v2 else if not (v3 <= 0) then v2 else ""
    else
        v1 = ""
    end

    v2 = DataHydrationUtils.getLocalPlayerUserId()

    if v2 == nil then
        v4 = ""
    elseif v2 ~= "" then
        v3 = tostring(v2)
        local v5 = tonumber(v3)
        v4 = if v5 == nil then v3 else if not (v5 <= 0) then v3 else ""
    else
        v4 = ""
    end

    local u55 = if v1 == "" then v4 else v1
    local u89 = DataHydrationUtils.observeLocalPlayerUserId(function(a1)
        -- Line: 76
        -- upvalues: u55 (ref), u8 (val), u10 (val), u15 (val), u14 (val)
        local v1

        if a1 == nil then
            v1 = ""
        elseif a1 ~= "" then
            local v2 = tostring(a1)
            local v3 = tonumber(v2)
            v1 = if v3 == nil then v2 else if not (v3 <= 0) then v2 else ""
        else
            v1 = ""
        end

        if v1 == u55 then
            return
        end

        u55 = v1
        u8.clear()
        u10.clear()
        u15(u14(false) + 1)
    end)
    local u91 = v1
    local u95 = Signals.createEffect(function(a1)
        -- Line: 87
        -- upvalues: LocalUserIdStore (upval), u91 (ref), u55 (ref), u8 (val), u10 (val), u15 (val), u14 (val)
        local v1, v2, v3
        local v4 = LocalUserIdStore.getCurrentUserId(a1)

        if v4 == nil then
            v1 = ""
        elseif v4 ~= "" then
            v2 = tostring(v4)
            v3 = tonumber(v2)
            v1 = if v3 == nil then v2 else if not (v3 <= 0) then v2 else ""
        else
            v1 = ""
        end

        if v1 == u91 then
            return
        end

        u91 = v1

        if v1 == nil then
            v4 = ""
        elseif v1 ~= "" then
            v2 = tostring(v1)
            v3 = tonumber(v2)
            v4 = if v3 == nil then v2 else if not (v3 <= 0) then v2 else ""
        else
            v4 = ""
        end

        if v4 == u55 then
            return
        end

        u55 = v4
        u8.clear()
        u10.clear()
        u15(u14(false) + 1)
    end)
    local u96 = false

    return {
        getCachedComment = function(a1) -- Line: 97; upvalues: u14 (val), u8 (val), getGenerationAwareResult (val); types: a1: string
            return (getGenerationAwareResult(u8.getCachedItem(a1), (u14(false))))
        end,
        getCachedMomentComments = function(a1) -- Line: 103; upvalues: u14 (val), u10 (val), getGenerationAwareResult (val); types: a1: string
            return (getGenerationAwareResult(u10.getItem(a1), (u14(false))))
        end,
        upsertComments = function(a1, a2) -- Line: 109; upvalues: u14 (val), u4 (val); types: a1: table, a2: number?
            if a2 ~= nil and a2 ~= u14(false) then
                return
            end

            local v1 = {}

            for i, j in a1 do
                v1[j.commentId] = j
            end

            u4.replaceItems(v1)
        end,
        upsertMomentComments = function(a1, a2) -- Line: 120; upvalues: u14 (val), u10 (val); types: a2: number?
            if a2 ~= nil and a2 ~= u14(false) then
                return
            end

            u10.replaceItems(a1)
        end,
        getOwnerGeneration = u14,
        clear = function() -- Line: 127; upvalues: u8 (val), u10 (val), u15 (val), u14 (val)
            u8.clear()
            u10.clear()
            u15(u14(false) + 1)
        end,
        dispose = function() -- Line: 131; upvalues: u96 (ref), u89 (val), u95 (val), u15 (val), u14 (val), u8 (val), u10 (val)
            if u96 then
                return
            end

            u96 = true
            u89()
            u95()
            u15(u14(false) + 1)
            u8.dispose()
            u10.dispose()
        end,
    }
end