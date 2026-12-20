-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseConfiguration.createUniverseConfigurationStore
-- Decompile time: 6.70 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchUniverseConfiguration = require(script.Parent.fetchUniverseConfiguration)
local getPrivacyTypeForAudiences = require(script.Parent.getPrivacyTypeForAudiences)

require(script.Parent.UniverseConfigurationStoreTypes)

return function(a1)
    -- Line: 24
    -- upvalues: createSingleEntityResolver (val), fetchUniverseConfiguration (val), Cryo (val)
    -- upvalues: getPrivacyTypeForAudiences (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u7 = 0
    local u8 = {}
    local u11 = createSingleEntityResolver(function(a1)
        -- Line: 30
        -- upvalues: u7 (ref), fetchUniverseConfiguration (upval), u3 (val), u8 (ref), Cryo (upval)
        -- types: a1: number
        u7 = u7 + 1
        local u3_2 = u7

        return (fetchUniverseConfiguration.fetchSummary(a1, u3)):andThen(function(a1_2)
            -- Line: 33
            -- upvalues: u8 (upval), a1 (val), u3_2 (val), Cryo (upval)
            local v1 = u8[a1]

            if v1 == nil then
                return a1_2
            end

            if u3_2 <= v1.generation then
                return Cryo.Dictionary.join(a1_2, v1.patch)
            end

            u8[a1] = nil

            return a1_2
        end)
    end)
    local u14 = createSingleEntityResolver(function(a1)
        -- Line: 46
        -- upvalues: fetchUniverseConfiguration (upval), u3 (val)
        -- types: a1: number
        return fetchUniverseConfiguration.fetchConfiguration(a1, u3)
    end)
    local u17 = createSingleEntityResolver(function(a1)
        -- Line: 49
        -- upvalues: fetchUniverseConfiguration (upval), u3 (val)
        -- types: a1: number
        return fetchUniverseConfiguration.fetchTeamCreate(a1, u3)
    end)

    local function getSummaryPatch(a1) -- Line: 53; upvalues: getPrivacyTypeForAudiences (upval)
        local v1 = {}

        if a1.name ~= nil then
            v1.name = a1.name
        end

        if a1.description ~= nil then
            v1.description = a1.description
        end

        if a1.isArchived ~= nil then
            v1.isArchived = a1.isArchived
        end

        if a1.audiences ~= nil then
            v1.audiences = a1.audiences
            v1.privacyType = getPrivacyTypeForAudiences(a1.audiences)
        end

        if next(v1) == nil then
            return nil
        end

        return v1
    end

    return {
        getSummary = u11.get,
        fetchSummary = u11.fetch,
        refreshSummary = function(a1)
            -- Line: 98
            -- upvalues: fetchUniverseConfiguration (upval), u3 (val), u11 (val)
            -- types: a1: number
            return (fetchUniverseConfiguration.fetchSummary(a1, u3)):andThen(function(a1_2)
                -- Line: 99
                -- upvalues: u11 (upval), a1 (val)
                u11.cache.replaceItem(tostring(a1), a1_2)
                return a1_2
            end)
        end,
        getAndFetchSummary = u11.getAndFetch,
        updateSummary = function(a1, a2) -- Line: 86; upvalues: u11 (val), Cryo (upval); types: a1: number
            local v1 = u11.get(a1).data(false)

            if v1 == nil then
                return
            end

            u11.update(a1, (Cryo.Dictionary.join(v1, a2)))
        end,
        getConfiguration = u14.get,
        fetchConfiguration = u14.fetch,
        refreshConfiguration = function(a1)
            -- Line: 105
            -- upvalues: fetchUniverseConfiguration (upval), u3 (val), u14 (val)
            -- types: a1: number
            return (fetchUniverseConfiguration.fetchConfiguration(a1, u3)):andThen(function(a1_2)
                -- Line: 108
                -- upvalues: u14 (upval), a1 (val)
                u14.cache.replaceItem(tostring(a1), a1_2)
                return a1_2
            end)
        end,
        getAndFetchConfiguration = u14.getAndFetch,
        updateConfiguration = function(a1, a2) -- Line: 76; upvalues: u14 (val), Cryo (upval); types: a1: number
            local v1 = u14.get(a1).data(false)

            if v1 == nil then
                return
            end

            u14.update(a1, (Cryo.Dictionary.join(v1, a2)))
        end,
        patchConfiguration = function(a1, a2)
            -- Line: 114
            -- upvalues: fetchUniverseConfiguration (upval), u3 (val), u14 (val), getSummaryPatch (val), u11 (val)
            -- upvalues: u8 (ref), u7 (ref), Cryo (upval)
            -- types: a1: number
            return (fetchUniverseConfiguration.patchConfiguration(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 120
                -- upvalues: u14 (upval), a1 (val), a2 (val), getSummaryPatch (upval), u11 (upval), u8 (upval)
                -- upvalues: u7 (upval), Cryo (upval)
                u14.update(a1, a1_2)
                u14.update(a1, a2)

                local v1 = getSummaryPatch(a2)

                if v1 ~= nil and u11.get(a1).data(false) ~= nil then
                    local v2 = {generation = u7, patch = v1}
                    u8[a1] = v2
                    local v3 = u11.get(a1).data(false)

                    if v3 ~= nil then
                        v2 = Cryo.Dictionary.join(v3, v1)
                        u11.update(a1, v2)
                    end
                end

                return (u14.get(a1).data(false))
            end)
        end,
        getTeamCreate = u17.get,
        fetchTeamCreate = u17.fetch,
        getAndFetchTeamCreate = u17.getAndFetch,
        setTeamCreate = function(a1, a2)
            -- Line: 137
            -- upvalues: fetchUniverseConfiguration (upval), u3 (val), u17 (val)
            -- types: a1: number, a2: boolean
            return (fetchUniverseConfiguration.setTeamCreate(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 138
                -- upvalues: u17 (upval), a1 (val)
                u17.update(a1, a1_2)
                return a1_2
            end)
        end,
        clear = function() -- Line: 144; upvalues: u7 (ref), u8 (ref), u11 (val), u14 (val), u17 (val)
            u7 = 0
            u8 = {}

            u11.clear()
            u14.clear()
            u17.clear()
        end,
        dispose = function() -- Line: 152; upvalues: u11 (val), u14 (val), u17 (val)
            u11.dispose()
            u14.dispose()
            u17.dispose()
        end,
    }
end