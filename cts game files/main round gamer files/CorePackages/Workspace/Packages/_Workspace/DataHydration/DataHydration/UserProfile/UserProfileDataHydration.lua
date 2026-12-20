-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UserProfile.UserProfileDataHydration
-- Decompile time: 17.04 ms

local fetchNamesWithRetries
local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local DataHydrationTypes = require(DataHydration.DataHydrationTypes)
local Signals = require(Parent.Signals)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local observeLocalPlayerUserId = require(DataHydration.DataHydrationUtils).observeLocalPlayerUserId
local u33 = game:DefineFastInt("UserProfileNamesRetryCount", 3)
local u35 = createDataCache()
local u36 = {}
local u38 = getLocalPlayerUserId()

;(Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
    -- Line: 85
    -- upvalues: getLocalPlayerUserId (val), u38 (ref), u36 (val)
    local v1 = getLocalPlayerUserId()

    if v1 ~= u38 then
        u38 = v1
        table.clear(u36)
    end
end)

local u47 = nil
local u48 = {}
local u49 = {}
local u50 = 0

local function getNamesStatusCache()
    -- Line: 102
    -- upvalues: u47 (ref), createDataCache (val), observeLocalPlayerUserId (val), u50 (ref), u48 (val), u49 (val)
    if u47 == nil then
        local u5 = createDataCache(
            nil,
            nil,
            {observeLocalUser = false}
        )
        u47 = u5

        observeLocalPlayerUserId(function() -- Line: 107; upvalues: u50 (upval), u48 (upval), u49 (upval), u5 (val)
            u50 = u50 + 1
            table.clear(u48)
            table.clear(u49)
            u5.clear()
        end)
    end

    return u47
end

local u52 = nil

local function getUserProfileStore() -- Line: 118; upvalues: u52 (ref), Parent (val)
    if not u52 then
        u52 = require(Parent.UserProfiles.Stores).UserProfileStore
    end

    return u52
end

local function getProfileModel(a1) -- Line: 125; upvalues: u52 (ref), Parent (val); types: a1: string
    if not u52 then
        u52 = require(Parent.UserProfiles.Stores).UserProfileStore
    end

    return (u52.get().getProfileByUserId(a1))
end

local function getStatusAndFetch(a1) -- Line: 129; upvalues: u35 (val), u52 (ref), Parent (val); types: a1: string
    local v1, v2 = u35.getItem(a1)

    if v2 then
        if not u52 then
            u52 = require(Parent.UserProfiles.Stores).UserProfileStore
        end

        ;(u52.get()).fetchNamesByUserIds(
            {a1},
            function(a1_2) -- Line: 132; upvalues: u35 (upval), a1 (val)
                if a1_2.status == "success" then
                    u35.replaceItem(a1, true)
                    return
                end

                if a1_2.status == "failed" then
                    u35.markItemsAsFailed({a1})
                end
            end
        )
    end

    return v1, v2
end

local function resolveUserProfileField(a1, a2, a3) -- Line: 143; types: a1: table, a2: string
    if a2 == "userId" then
        return (tonumber(a1.userId))
    end

    if a2 == "username" then
        return a1.names.getUsername(a3)
    end

    if a2 == "displayName" then
        return a1.names.getDisplayName(a3)
    end

    if a2 ~= "isVerified" then
        return nil
    end

    if a1.getIsVerified ~= nil then
        return (a1.getIsVerified(a3))
    end

    return nil
end

function fetchNamesWithRetries(a1, a2, a3)
    -- Line: 223
    -- upvalues: u50 (ref), u49 (val), u52 (ref), Parent (val), getNamesStatusCache (val), u33 (val)
    -- upvalues: fetchNamesWithRetries (val)
    -- types: a1: string, a2: number, a3: number
    if a3 ~= u50 then
        return
    end

    u49[a1] = true

    if not u52 then
        u52 = require(Parent.UserProfiles.Stores).UserProfileStore
    end

    ;(u52.get()).fetchNamesByUserIds(
        {a1},
        function(a1_2)
            -- Line: 228
            -- upvalues: a3 (val), u50 (upval), u49 (upval), a1 (val), getNamesStatusCache (upval), a2 (val)
            -- upvalues: u33 (upval), fetchNamesWithRetries (upval)
            if a3 ~= u50 then
                return
            end

            if a1_2.status == "success" then
                u49[a1] = nil
                getNamesStatusCache().replaceItem(a1, true)

                return
            end

            if a1_2.status == "failed" then
                if a2 < u33 then
                    task.delay(2 ^ a2 + math.random(), fetchNamesWithRetries, a1, a2 + 1, a3)
                    return
                end

                u49[a1] = nil
                ;(getNamesStatusCache()).markItemsAsFailed({a1})
            end
        end
    )
end

local function getAndFetchUserNames(a1)
    -- Line: 247
    -- upvalues: u48 (val), Signals (val), getNamesStatusCache (val), u49 (val), fetchNamesWithRetries (val), u50 (ref)
    -- upvalues: DataHydrationTypes (val), u52 (ref), Parent (val)
    local u3 = tostring(a1)
    local v1 = u48[u3]

    if v1 ~= nil then
        return v1
    end

    local u9 = Signals.createComputed(function(a1)
        -- Line: 254
        -- upvalues: getNamesStatusCache (upval), u3 (val), u49 (upval), fetchNamesWithRetries (upval), u50 (upval)
        local v1, v2 = getNamesStatusCache().getItem(u3)

        if v2 and not u49[u3] then
            fetchNamesWithRetries(u3, 0, u50)
        end

        return v1.status(a1)
    end)
    local v2 = {
        names = Signals.createComputed(function(a1)
            -- Line: 262
            -- upvalues: u9 (val), DataHydrationTypes (upval), u3 (val), u52 (upval), Parent (upval)
            if (u9(a1)) ~= DataHydrationTypes.DataStatus.Ready then
                return nil
            end

            if not u52 then
                u52 = require(Parent.UserProfiles.Stores).UserProfileStore
            end

            local v1 = u52.get().getProfileByUserId(u3)

            if v1 == nil then
                return nil
            end

            return {
                combinedName = v1.names.getCombinedName(a1),
                username = v1.names.getUsername(a1),
            }
        end),
        status = u9,
    }
    u48[u3] = v2

    return v2
end

local function nonEmpty(a1) -- Line: 281; types: a1: string?
    if a1 ~= "" then
        return a1
    end

    return nil
end

return {
    resolveField = function(a1, a2, a3, a4, a5)
        -- Line: 156
        -- upvalues: getStatusAndFetch (val), DataHydrationTypes (val), u52 (ref), Parent (val)
        -- upvalues: resolveUserProfileField (val)
        -- types: a1: string, a2: table, a3: string, a5: boolean?
        if #a2 < 2 then
            return nil, nil
        end

        local v1 = tostring(a3)
        local v2 = getStatusAndFetch(v1).status(a4)

        if v2 ~= DataHydrationTypes.DataStatus.Ready then
            return nil, v2
        end

        if not u52 then
            u52 = require(Parent.UserProfiles.Stores).UserProfileStore
        end

        local v3 = u52.get().getProfileByUserId(v1)

        if not v3 then
            return nil, v2
        end

        return (resolveUserProfileField(v3, a2[2], a4)), v2
    end,
    updateFromHydration = function(a1) -- Line: 322; upvalues: u52 (ref), Parent (val), u35 (val); types: a1: table
        if not u52 then
            u52 = require(Parent.UserProfiles.Stores).UserProfileStore
        end

        u52.get().updateFromHydration(a1)

        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            v1[if j.userId == nil then i else tostring(j.userId)] = true
        end

        u35.replaceItems(v1)
    end,
    getAndFetchUserInfo = function(a1)
        -- Line: 188
        -- upvalues: u36 (val), Signals (val), getStatusAndFetch (val), DataHydrationTypes (val), u52 (ref)
        -- upvalues: Parent (val)
        local u3 = tostring(a1)
        local v1 = u36[u3]

        if v1 ~= nil then
            return v1
        end

        local u9 = Signals.createComputed(function(a1) -- Line: 195; upvalues: getStatusAndFetch (upval), u3 (val)
            return getStatusAndFetch(u3).status(a1)
        end)
        local v2 = {
            info = Signals.createComputed(function(a1)
                -- Line: 200
                -- upvalues: u9 (val), DataHydrationTypes (upval), u3 (val), u52 (upval), Parent (upval)
                if (u9(a1)) ~= DataHydrationTypes.DataStatus.Ready then
                    return nil
                end

                if not u52 then
                    u52 = require(Parent.UserProfiles.Stores).UserProfileStore
                end

                local v1 = u52.get().getProfileByUserId(u3)

                if v1 == nil then
                    return nil
                end

                return {
                    userId = tonumber(u3),
                    displayName = v1.names.getDisplayName(a1),
                    username = v1.names.getUsername(a1),
                    hasVerifiedBadge = if v1.getIsVerified == nil then false else v1.getIsVerified(a1),
                }
            end),
            status = u9,
        }
        u36[u3] = v2

        return v2
    end,
    getAndFetchUserNames = getAndFetchUserNames,
    getAndFetchUserNamesByUserIds = function(a1)
        -- Line: 286
        -- upvalues: getAndFetchUserNames (val), Signals (val), DataHydrationTypes (val)
        -- types: a1: table
        local u1 = {}

        for i, j in a1 do
            if tonumber(j) ~= nil then
                u1[j] = (getAndFetchUserNames(j))
            end
        end

        return Signals.createComputed(function(a1) -- Line: 294; upvalues: DataHydrationTypes (upval), u1 (val)
            local combinedName, username, v1, v2, v3
            local Ready = DataHydrationTypes.DataStatus.Ready
            local v4 = {}
            local v5 = nil
            local v6 = nil
            local v7 = a1

            for i, j in u1, v5, v6 do
                v2 = j.status(v7)

                if v2 == DataHydrationTypes.DataStatus.NotReady then
                    Ready = DataHydrationTypes.DataStatus.NotReady
                elseif v2 == DataHydrationTypes.DataStatus.Failed
                    and Ready == DataHydrationTypes.DataStatus.Ready then
                    Ready = DataHydrationTypes.DataStatus.Failed
                end

                v3 = j.names(v7)

                if v3 then
                    v1 = {}
                    combinedName = v3.combinedName
                    v1.combinedName = if combinedName == "" then nil else combinedName
                    username = v3.username
                    v1.username = if username == "" then nil else username
                    v4[i] = v1
                end
            end

            return {status = Ready, namesByUserId = v4}
        end)
    end,
}