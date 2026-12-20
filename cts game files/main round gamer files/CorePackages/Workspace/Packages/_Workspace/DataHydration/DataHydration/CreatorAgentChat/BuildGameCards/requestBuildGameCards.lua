-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local decodeBuildGameCardsResponse = require(script.Parent.decodeBuildGameCardsResponse)
local getDefaultAuthHeaders = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local resolveCasApiUrl = require(script.Parent.Parent.Env.resolveCasApiUrl)

local function buildRequestUrl(a1) -- Line: 26; upvalues: resolveCasApiUrl (val), UrlBuilder (val); types: a1: table
    local url = a1.url or resolveCasApiUrl("/creator-agents-service/v1/build/game-cards")
    local v1 = {}

    if a1.limit ~= nil then
        v1.limit = tostring(a1.limit)
    end

    if a1.seed ~= nil and a1.seed ~= "" then
        v1.seed = a1.seed
    end

    if a1.cursor ~= nil and a1.cursor ~= "" then
        v1.cursor = a1.cursor
    end

    if next(v1) == nil then
        return url
    end

    return UrlBuilder.addQueryString(url, v1)
end

return function(a1)
    -- Line: 44
    -- upvalues: getDefaultAuthHeaders (val), buildRequestUrl (val), decodeBuildGameCardsResponse (val)
    -- upvalues: HttpClient (val)
    -- types: a1: table?
    local v1 = a1 or {}
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "cas.build-game-cards",
        url = buildRequestUrl(v1),
        headers = (v1.getAuthHeaders or getDefaultAuthHeaders)(),
        network = v1.network,
        decode = decodeBuildGameCardsResponse,
    })
end