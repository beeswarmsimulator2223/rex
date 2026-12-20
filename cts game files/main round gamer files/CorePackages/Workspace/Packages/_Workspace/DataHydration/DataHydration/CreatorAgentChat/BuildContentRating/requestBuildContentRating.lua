-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.BuildContentRating.requestBuildContentRating
-- Decompile time: 4.45 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local getDefaultAuthHeaders = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local resolveCasApiUrl = require(script.Parent.Parent.Env.resolveCasApiUrl)
local withCsrfRetry = require(DataHydration.withCsrfRetry)
local u26 = {ready = true, applying = true, applied = true}

local function toEgsLocaleCode(a1) -- Line: 57; types: a1: string
    return (string.gsub(string.lower(if a1 ~= "" then a1 else "en-us"), "-", "_"))
end

local function decodeContentRating(a1) -- Line: 62; upvalues: u26 (val)
    if typeof(a1) ~= "table" then
        error("content rating response is not an object")
    end

    local state = a1.state

    if state ~= "none" and state ~= "rating" then
        if typeof(state) ~= "string" or not u26[state] then
            error((("content rating response has an unknown state: %*"):format((tostring(state)))))
        end
    end

    local v1 = a1.viewed == true

    if u26[state] ~= true then
        return {state = state, viewed = v1}
    end

    local runId = a1.runId
    local rating = a1.rating
    local displayName = if typeof(rating) ~= "table" then nil else rating.displayName

    if typeof(runId) ~= "string" or runId == "" or typeof(displayName) ~= "string" then
        error((("content rating response in state %* is missing runId or rating"):format(state)))
    end

    return {state = state, runId = runId, displayName = displayName, viewed = v1}
end

local function decodeApplyResult(a1) -- Line: 89
    return {state = "applying"}
end

local function post(a1, a2, a3, a4, a5)
    -- Line: 93
    -- upvalues: getDefaultAuthHeaders (val), HttpClient (val), resolveCasApiUrl (val), withCsrfRetry (val)
    -- types: a1: table, a2: string, a3: table, a4: string, a5: function
    local getAuthHeaders = a1.getAuthHeaders or getDefaultAuthHeaders
    local fetch = HttpClient.fetch
    local v1 = {method = "POST"}
    local url = a1.url or resolveCasApiUrl(a2)
    v1.url = url
    v1.headers = getAuthHeaders()
    v1.body = a3
    local network = a1.network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
    v1.network = network
    v1.analyticsKey = a4
    v1.decode = a5

    return fetch(v1)
end

return {
    requestGet = function(a1) -- Line: 113; upvalues: post (val), decodeContentRating (val)
        local v1 = {universeId = a1.universeId}
        local localeCode = a1.localeCode
        v1.localeCode = string.gsub(string.lower(if localeCode ~= "" then localeCode else "en-us"), "-", "_")
        v1.markViewed = a1.markViewed

        return post(a1, "/creator-agents-service/v1/build/content-rating/get", v1, "cas.content-rating.get", decodeContentRating)
    end,
    requestApply = function(a1) -- Line: 121; upvalues: post (val), decodeApplyResult (val)
        return post(
            a1,
            "/creator-agents-service/v1/build/content-rating/apply",
            {universeId = a1.universeId, runId = a1.runId},
            "cas.content-rating.apply",
            decodeApplyResult
        )
    end,
}