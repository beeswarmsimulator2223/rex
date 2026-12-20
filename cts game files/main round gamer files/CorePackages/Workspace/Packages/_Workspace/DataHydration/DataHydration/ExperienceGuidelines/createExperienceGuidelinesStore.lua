-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.createExperienceGuidelinesStore
-- Decompile time: 3.24 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local FFlagExperienceGuidelinesRatingDisplayStore = require(DataHydration.Flags.FFlagExperienceGuidelinesRatingDisplayStore)
local createRatingDisplayResolver = require(script.Parent.createRatingDisplayResolver)
local fetchExperienceGuidelines = require(script.Parent.fetchExperienceGuidelines)
local syncGuidelinesAgeToGameStores = require(script.Parent.syncGuidelinesAgeToGameStores).syncGuidelinesAgeToGameStores

require(script.Parent.ExperienceGuidelinesStoreTypes)

return function(a1)
    -- Line: 24
    -- upvalues: createSingleEntityResolver (val), fetchExperienceGuidelines (val), syncGuidelinesAgeToGameStores (val)
    -- upvalues: FFlagExperienceGuidelinesRatingDisplayStore (val), createRatingDisplayResolver (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u9 = createSingleEntityResolver(function(a1)
        -- Line: 28
        -- upvalues: fetchExperienceGuidelines (upval), u3 (val), syncGuidelinesAgeToGameStores (upval)
        -- types: a1: number
        return (fetchExperienceGuidelines.fetchDetailedGuidelines(a1, u3)):andThen(function(a1_2)
            -- Line: 31
            -- upvalues: syncGuidelinesAgeToGameStores (upval), a1 (val)
            syncGuidelinesAgeToGameStores(a1, a1_2)
            return a1_2
        end)
    end)
    local u15 = if not FFlagExperienceGuidelinesRatingDisplayStore then
        nil
    else
        createRatingDisplayResolver(u3)

    return {
        getDetailedGuidelines = u9.get,
        fetchDetailedGuidelines = u9.fetch,
        refreshDetailedGuidelines = function(a1)
            -- Line: 37
            -- upvalues: fetchExperienceGuidelines (upval), u3 (val), u9 (val), syncGuidelinesAgeToGameStores (upval)
            -- types: a1: number
            return (fetchExperienceGuidelines.fetchDetailedGuidelines(a1, u3)):andThen(function(a1_2)
                -- Line: 40
                -- upvalues: u9 (upval), a1 (val), syncGuidelinesAgeToGameStores (upval)
                u9.cache.replaceItem(tostring(a1), a1_2)
                syncGuidelinesAgeToGameStores(a1, a1_2)

                return a1_2
            end)
        end,
        getAndFetchDetailedGuidelines = u9.getAndFetch,
        updateDetailedGuidelines = function(a1, a2) -- Line: 56; upvalues: u9 (val), syncGuidelinesAgeToGameStores (upval); types: a1: number
            u9.update(a1, a2)
            syncGuidelinesAgeToGameStores(a1, a2)
        end,
        getRatingDisplay = if not FFlagExperienceGuidelinesRatingDisplayStore then nil else u15.getRatingDisplay,
        getAndFetchRatingDisplay = if not FFlagExperienceGuidelinesRatingDisplayStore then nil else u15.getAndFetchRatingDisplay,
        getAndFetchRatingDisplays = if not FFlagExperienceGuidelinesRatingDisplayStore then nil else u15.getAndFetchRatingDisplays,
        fetchRatingDisplay = if not FFlagExperienceGuidelinesRatingDisplayStore then nil else u15.fetchRatingDisplay,
        getRatingDisplayAccountResetGeneration = if not FFlagExperienceGuidelinesRatingDisplayStore then nil else u15.getAccountResetGeneration,
        clear = if not FFlagExperienceGuidelinesRatingDisplayStore then
            u9.clear
        else
            function() -- Line: 76; upvalues: u9 (val), u15 (val)
                u9.clear()
                u15.clear()
            end,
        dispose = if not FFlagExperienceGuidelinesRatingDisplayStore then
            u9.dispose
        else
            function() -- Line: 82; upvalues: u9 (val), u15 (val)
                u9.dispose()
                u15.dispose()
            end,
    }
end