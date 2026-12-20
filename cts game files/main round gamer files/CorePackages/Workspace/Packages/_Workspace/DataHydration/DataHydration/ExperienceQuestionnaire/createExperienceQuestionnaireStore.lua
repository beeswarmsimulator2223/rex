-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceQuestionnaire.createExperienceQuestionnaireStore
-- Decompile time: 4.63 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchExperienceQuestionnaire = require(script.Parent.fetchExperienceQuestionnaire)

require(script.Parent.ExperienceQuestionnaireStoreTypes)

return function(a1)
    -- Line: 23
    -- upvalues: createSingleEntityResolver (val), fetchExperienceQuestionnaire (val), createDataCache (val)
    -- upvalues: createDataResolver (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u9 = createSingleEntityResolver(function(a1)
        -- Line: 27
        -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
        -- types: a1: number
        return fetchExperienceQuestionnaire.fetchEligibility(a1, u3)
    end)
    local u12 = createSingleEntityResolver(function(a1)
        -- Line: 30
        -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
        -- types: a1: number
        return fetchExperienceQuestionnaire.fetchMetadataStatus(a1, u3)
    end)
    local u15 = createSingleEntityResolver(function(a1)
        -- Line: 33
        -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
        -- types: a1: number
        return fetchExperienceQuestionnaire.fetchActiveResponse(a1, u3)
    end)
    local u18 = createSingleEntityResolver(function(a1)
        -- Line: 36
        -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
        -- types: a1: number
        return fetchExperienceQuestionnaire.fetchLatestQuestionnaire(a1, u3)
    end)
    local u21 = createSingleEntityResolver(function(a1)
        -- Line: 39
        -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
        -- types: a1: number
        return fetchExperienceQuestionnaire.fetchLatestSubmission(a1, u3)
    end)
    local u27 = createDataResolver({
        supportsMultiGet = false,
        cache = createDataCache(),
        fetchFn = function(a1, a2) -- Line: 49; upvalues: fetchExperienceQuestionnaire (upval), u3 (val); types: a1: string
            return fetchExperienceQuestionnaire.fetchQuestionnaireById(a1, u3)
        end,
    })

    return {
        getEligibility = u9.get,
        fetchEligibility = u9.fetch,
        getAndFetchEligibility = u9.getAndFetch,
        getMetadataStatus = u12.get,
        fetchMetadataStatus = u12.fetch,
        getAndFetchMetadataStatus = u12.getAndFetch,
        getActiveResponse = u15.get,
        fetchActiveResponse = u15.fetch,
        getAndFetchActiveResponse = u15.getAndFetch,
        getLatestQuestionnaire = u18.get,
        fetchLatestQuestionnaire = u18.fetch,
        getAndFetchLatestQuestionnaire = u18.getAndFetch,
        getQuestionnaireById = function(a1) -- Line: 104; upvalues: u27 (val)
            return u27.getCachedItem(a1)
        end,
        fetchQuestionnaireById = function(a1) -- Line: 107; upvalues: u27 (val)
            return u27.fetchItem(a1)
        end,
        getAndFetchQuestionnaireById = function(a1) -- Line: 110; upvalues: u27 (val)
            return u27.getAndFetchItem(a1)
        end,
        getLatestSubmission = u21.get,
        fetchLatestSubmission = u21.fetch,
        getAndFetchLatestSubmission = u21.getAndFetch,
        saveSubmission = function(a1, a2)
            -- Line: 57
            -- upvalues: fetchExperienceQuestionnaire (upval), u3 (val), u15 (val), u21 (val)
            -- types: a1: number
            return (fetchExperienceQuestionnaire.saveSubmission(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 61
                -- upvalues: u15 (upval), a1 (val), u21 (upval)
                u15.fetch(a1)
                u21.fetch(a1)

                return a1_2
            end)
        end,
        validateResponses = function(a1) -- Line: 119; upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
            return fetchExperienceQuestionnaire.validateResponses(a1, u3)
        end,
        previewSubmission = function(a1) -- Line: 122; upvalues: fetchExperienceQuestionnaire (upval), u3 (val)
            return fetchExperienceQuestionnaire.previewSubmission(a1, u3)
        end,
        clear = function() -- Line: 69; upvalues: u9 (val), u12 (val), u15 (val), u18 (val), u27 (val), u21 (val)
            u9.clear()
            u12.clear()
            u15.clear()
            u18.clear()
            u27.clear()
            u21.clear()
        end,
        dispose = function() -- Line: 78; upvalues: u9 (val), u12 (val), u15 (val), u18 (val), u27 (val), u21 (val)
            u9.dispose()
            u12.dispose()
            u15.dispose()
            u18.dispose()
            u27.dispose()
            u21.dispose()
        end,
    }
end