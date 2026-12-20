-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceQuestionnaire.fetchExperienceQuestionnaire
-- Decompile time: 3.54 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.ExperienceQuestionnaireStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function resolveBase(a1) -- Line: 20; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.APIS

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 25
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

local function get(a1, a2, a3)
    -- Line: 30
    -- upvalues: UrlBase (val), fetch (val), asPromise (val)
    -- types: a1: table?, a2: string, a3: string
    local v1 = a1 or {}
    return asPromise(
        (fetch({
            method = "GET",
            network = v1.network,
            url = (v1.baseUrl or UrlBase.APIS) .. "/experience-questionnaire/v1" .. a2,
            analyticsKey = a3,
            decode = function(a1) -- Line: 41
                return a1
            end,
        }))
    )
end

local function post(a1, a2, a3, a4)
    -- Line: 48
    -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
    -- types: a1: table?, a2: string, a4: string
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.APIS
    local v2 = {method = "POST"}
    local network_2 = (a1 or {}).network
        or withCsrfRetry(HttpClient.createRequestInternalNetwork())
    v2.network = network_2
    v2.url = baseUrl .. "/experience-questionnaire/v1" .. a2
    v2.body = a3
    v2.analyticsKey = a4

    function v2.decode(a1) -- Line: 61
        return a1
    end

    return asPromise((fetch(v2)))
end

return {
    fetchEligibility = function(a1, a2) -- Line: 70; upvalues: get (val); types: a1: number, a2: table?
        return get(a2, ("/eligibility/%d"):format(a1), "experience-questionnaire.get-eligibility")
    end,
    fetchMetadataStatus = function(a1, a2) -- Line: 77; upvalues: get (val); types: a1: number, a2: table?
        return get(a2, ("/metadata/%d/status"):format(a1), "experience-questionnaire.get-metadata-status")
    end,
    fetchActiveResponse = function(a1, a2) -- Line: 84; upvalues: get (val); types: a1: number, a2: table?
        return get(a2, ("/responses/%d"):format(a1), "experience-questionnaire.get-active-response")
    end,
    fetchLatestQuestionnaire = function(a1, a2) -- Line: 91; upvalues: get (val); types: a1: number, a2: table?
        return get(a2, ("/questionnaires/%d/latest"):format(a1), "experience-questionnaire.get-latest-questionnaire")
    end,
    fetchQuestionnaireById = function(a1, a2) -- Line: 102; upvalues: get (val); types: a1: string, a2: table?
        return get(a2, "/questionnaires/" .. a1, "experience-questionnaire.get-questionnaire-by-id")
    end,
    fetchLatestSubmission = function(a1, a2) -- Line: 109; upvalues: get (val); types: a1: number, a2: table?
        return get(a2, ("/responses/%d/submissions/latest"):format(a1), "experience-questionnaire.get-latest-submission")
    end,
    saveSubmission = function(a1, a2, a3) -- Line: 120; upvalues: post (val); types: a1: number, a3: table?
        return post(a3, ("/responses/%d/submissions"):format(a1), a2, "experience-questionnaire.save-submission")
    end,
    validateResponses = function(a1, a2) -- Line: 133; upvalues: post (val); types: a2: table?
        return post(a2, "/responses/validate", a1, "experience-questionnaire.validate-responses")
    end,
    previewSubmission = function(a1, a2) -- Line: 140; upvalues: post (val); types: a2: table?
        return post(a2, "/responses/preview", a1, "experience-questionnaire.preview-submission")
    end,
}