-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Profile.createProfileCTAStore
-- Decompile time: 20.02 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local u29 = (require(Parent.Loggers)).Logger:new(script.Name)
local Requests = require(DataHydration.Profile.Requests)

require(DataHydration.Profile.Enums.ProfileCTAEnums)

local hydratePresenceFromProfileMetadata = require(DataHydration.Profile.hydratePresenceFromProfileMetadata)
local FFlagProfileCTAHydratePresenceFromMetadata = require(DataHydration.Flags.FFlagProfileCTAHydratePresenceFromMetadata)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local FFlagGameJoinCardSupportedActions = (require(Parent.SharedFlags)).FFlagGameJoinCardSupportedActions
local FFlagUserListActionsV2 = require(Parent.SharedFlags).FFlagUserListActionsV2

game:DefineFastInt("ProfileCTAStoreProcessDelaySec", 1)

local function v1() -- Line: 61
    return game:GetFastInt("ProfileCTAStoreProcessDelaySec")
end

local u71 = game:DefineFastInt("ProfileJoinUserActionsProcessDelaySec", 0)
local u72 = {{component = "Actions", excludeContextualActions = true}}
local u74 = {}
u74[1] = {
    component = "Actions",
    excludeContextualActions = true,
    isActionsV2Supported = true,
    supportedActions = require(DataHydration.Profile.UserListSupportedActions),
}
local u80 = {}
u80[1] = {
    component = "JoinUserActions",
    supportedActions = if not FFlagGameJoinCardSupportedActions then
        nil
    else
        require(DataHydration.Profile.JoinUserActionsSupportedActions),
}

return function(a1)
    -- Line: 94
    -- upvalues: createDataCache (val), FFlagJoinabilityCTARefactor (val), FFlagUserListActionsV2 (val), u74 (val)
    -- upvalues: u72 (val), Cryo (val), Requests (val), FFlagProfileCTAHydratePresenceFromMetadata (val)
    -- upvalues: hydratePresenceFromProfileMetadata (val), createDataResolver (val), u71 (val), u29 (val), u80 (val)
    -- upvalues: DataHydration (val), Promise (val)
    -- types: a1: table?
    local u2 = createDataCache()
    local u6 = if not FFlagJoinabilityCTARefactor then nil else createDataCache()
    local components = if not FFlagJoinabilityCTARefactor then
        if not FFlagUserListActionsV2 then u72 else u74
    else
        if not a1 then
            if not FFlagUserListActionsV2 then u72 else u74
        else
            if not a1.components then
                if not FFlagUserListActionsV2 then u72 else u74
            else
                a1.components
    local component = if not FFlagJoinabilityCTARefactor then
        "Actions"
    else
        if not components[1] then "Actions" else components[1].component

    local function fetchComponent(a1, a2, a3, a4)
        -- Line: 110
        -- upvalues: Cryo (upval), Requests (upval), FFlagProfileCTAHydratePresenceFromMetadata (upval)
        -- upvalues: hydratePresenceFromProfileMetadata (upval)
        -- types: a1: table, a2: table, a3: string, a4: boolean?
        local u8 = Cryo.Dictionary.keys(a1)
        return (Requests.GetUserProfileCTA(u8, a2)):andThen(function(a1)
            -- Line: 117
            -- upvalues: u8 (val), a3 (val), FFlagProfileCTAHydratePresenceFromMetadata (upval), a4 (val)
            -- upvalues: hydratePresenceFromProfileMetadata (upval)
            local v1 = {}

            if a1.responseBody and a1.responseBody.profiles then
                local v2, v3
                local v4 = nil
                local v5 = nil

                for i, j in u8, v4, v5 do
                    v2 = tostring(j)
                    v3 = a1.responseBody.profiles[v2]
                    v1[v2] = v3 and v3.components and v3.components[a3] or {}

                    if FFlagProfileCTAHydratePresenceFromMetadata and a4 then
                        hydratePresenceFromProfileMetadata(v2, v3 and v3.metadata)
                    end
                end
            end

            return v1
        end)
    end

    local u37 = createDataResolver({
        requestBatchSize = 25,
        cache = u2,
        queueProcessDelaySec = game:GetFastInt("ProfileCTAStoreProcessDelaySec"),
        fetchFn = function(a1)
            -- Line: 141
            -- upvalues: FFlagJoinabilityCTARefactor (upval), fetchComponent (val), components (val), component (val)
            -- upvalues: Cryo (upval), Requests (upval), FFlagUserListActionsV2 (upval), u74 (upval)
            -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval), hydratePresenceFromProfileMetadata (upval)
            -- types: a1: table
            if FFlagJoinabilityCTARefactor then
                return fetchComponent(a1, components, component, true)
            end

            local u12 = Cryo.Dictionary.keys(a1)
            local v1 = if not FFlagUserListActionsV2 then nil else u74

            return ((Requests.GetUserProfileCTA(u12, v1)):andThen(function(a1)
                -- Line: 148
                -- upvalues: u12 (val), FFlagProfileCTAHydratePresenceFromMetadata (upval)
                -- upvalues: hydratePresenceFromProfileMetadata (upval)
                local v1 = {}

                if a1.responseBody and a1.responseBody.profiles then
                    local v2, v3
                    local v4 = nil
                    local v5 = nil

                    for i, j in u12, v4, v5 do
                        v2 = tostring(j)
                        v3 = a1.responseBody.profiles[v2]
                        v1[v2] = v3 and v3.components and v3.components.Actions or {}

                        if FFlagProfileCTAHydratePresenceFromMetadata then
                            hydratePresenceFromProfileMetadata(v2, v3 and v3.metadata)
                        end
                    end
                end

                return v1
            end)):catch(function(a1) -- Line: 166
                return {}
            end)
        end,
    })
    local u50 = if not FFlagJoinabilityCTARefactor then
        nil
    else
        createDataResolver({
            requestBatchSize = 25,
            replaceItems = true,
            cache = u6,
            queueProcessDelaySec = u71,
            logError = function(a1) -- Line: 178; upvalues: u29 (upval)
                u29:warning((("Failed to fetch JoinUserActions: %*"):format((tostring(a1)))))
            end,
            fetchFn = function(a1)
                -- Line: 181
                -- upvalues: u80 (upval), Cryo (upval), Requests (upval)
                -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval)
                -- upvalues: hydratePresenceFromProfileMetadata (upval), DataHydration (upval), Promise (upval)
                -- types: a1: table
                local v1 = u80
                local component = u80[1].component
                local u9 = Cryo.Dictionary.keys(a1)
                local v2 = Requests.GetUserProfileCTA(u9, v1)
                local u15 = true
                local v3 = v2:andThen(function(a1)
                    -- Line: 117
                    -- upvalues: u9 (val), component (val), FFlagProfileCTAHydratePresenceFromMetadata (upval)
                    -- upvalues: u15 (val), hydratePresenceFromProfileMetadata (upval)
                    local v1 = {}

                    if a1.responseBody and a1.responseBody.profiles then
                        local v2, v3
                        local v4 = nil
                        local v5 = nil

                        for i, j in u9, v4, v5 do
                            v2 = tostring(j)
                            v3 = a1.responseBody.profiles[v2]
                            v1[v2] = v3 and v3.components and v3.components[component] or {}

                            if FFlagProfileCTAHydratePresenceFromMetadata and u15 then
                                hydratePresenceFromProfileMetadata(v2, v3 and v3.metadata)
                            end
                        end
                    end

                    return v1
                end)
                local JoinUserActionsTelemetry = require(DataHydration.Profile.JoinUserActionsTelemetry)

                return (v3:andThen(function(a1) -- Line: 192; upvalues: JoinUserActionsTelemetry (val)
                    JoinUserActionsTelemetry.logFetchResult("Success")
                    return a1
                end)):catch(function(a1) -- Line: 196; upvalues: JoinUserActionsTelemetry (val), Promise (upval)
                    JoinUserActionsTelemetry.logFetchResult("Failed")
                    return Promise.reject(a1)
                end)
            end,
        })
    local v1 = if not FFlagJoinabilityCTARefactor then
        nil
    else
        function(a1, a2) -- Line: 235; upvalues: u50 (val); types: a1: string, a2: boolean?
            local v1 = nil

            if a2 ~= nil then
                local u4 = a2 == true

                function v1(a1) -- Line: 239; upvalues: u4 (val); types: a1: table?
                    return u4
                end
            end

            return u50.getAndFetchItem(a1, v1)
        end

    return {
        getCTA = function(a1, a2) -- Line: 204; upvalues: u37 (val); types: a1: string, a2: boolean?
            local v1 = nil

            if a2 ~= nil then
                local u4 = a2 == true

                function v1(a1) -- Line: 208; upvalues: u4 (val); types: a1: table?
                    return u4
                end
            end

            return u37.getAndFetchItem(a1, v1)
        end,
        getBatchCTAs = function(a1, a2) -- Line: 215; upvalues: u37 (val); types: a1: table, a2: table?
            local v1 = nil

            if a2 then
                local u3 = 0

                function v1(a1_2) -- Line: 222; upvalues: u3 (ref), a1 (val), a2 (val); types: a1_2: table?
                    u3 = u3 + 1
                    local v1 = a1[u3]

                    if v1 then
                        return a2[v1] == true
                    end

                    return false
                end
            end

            return u37.getAndFetchItems(a1, v1)
        end,
        getJoinUserActions = v1,
        clear = function()
            -- Line: 247
            -- upvalues: u2 (val), u37 (val), FFlagJoinabilityCTARefactor (upval), u6 (val), u50 (val)
            u2.clear()
            u37.clear()

            if FFlagJoinabilityCTARefactor then
                u6.clear()
                u50.clear()
            end
        end,
        dispose = function() -- Line: 256; upvalues: u37 (val), FFlagJoinabilityCTARefactor (upval), u50 (val)
            u37.dispose()

            if FFlagJoinabilityCTARefactor then
                u50.dispose()
            end
        end,
    }
end