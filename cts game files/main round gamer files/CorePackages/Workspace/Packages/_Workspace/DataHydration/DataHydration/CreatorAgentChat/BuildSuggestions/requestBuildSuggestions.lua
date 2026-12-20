-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.BuildSuggestions.requestBuildSuggestions
-- Decompile time: 2.68 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FFlagBuildFTUXChipInfiniteScroll = require(Parent.SharedFlags).FFlagBuildFTUXChipInfiniteScroll
local decodeBuildSuggestionsResponse = require(script.Parent.decodeBuildSuggestionsResponse)
local getDefaultAuthHeaders = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local resolveAcpUrl = require(script.Parent.Parent.Env.resolveAcpUrl)
local withCsrfRetry = require(DataHydration.withCsrfRetry)

local function resolveBuildSuggestionsUrl() -- Line: 28; upvalues: resolveAcpUrl (val), UrlBase (val)
    local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber

    if sitetestNumber ~= nil then
        return (("https://apis.sitetest%*.robloxlabs.com/creator-agents-service/v1/build/suggestions"):format(sitetestNumber))
    end

    return UrlBase.APIS .. "/creator-agents-service/v1/build/suggestions"
end

return function(a1)
    -- Line: 36
    -- upvalues: getDefaultAuthHeaders (val), resolveAcpUrl (val), UrlBase (val), FFlagBuildFTUXChipInfiniteScroll (val)
    -- upvalues: withCsrfRetry (val), HttpClient (val), decodeBuildSuggestionsResponse (val)
    -- types: a1: table
    local getAuthHeaders = a1.getAuthHeaders or getDefaultAuthHeaders
    local v1 = if a1.selectedChip == nil then nil else {value = a1.selectedChip}
    local v2 = {method = "POST", analyticsKey = "cas.build-suggestions"}
    local url = a1.url

    if not url then
        local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber
        url = if sitetestNumber == nil then
            UrlBase.APIS .. "/creator-agents-service/v1/build/suggestions"
        else
            ("https://apis.sitetest%*.robloxlabs.com/creator-agents-service/v1/build/suggestions"):format(sitetestNumber)
    end

    v2.url = url
    v2.headers = getAuthHeaders()
    v2.body = {
        prompt = a1.prompt,
        selected_chip = v1,
        seed = if not FFlagBuildFTUXChipInfiniteScroll then nil else a1.seed,
        cursor = if not FFlagBuildFTUXChipInfiniteScroll then nil else a1.cursor,
    }
    local network = a1.network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
    v2.network = network
    v2.decode = decodeBuildSuggestionsResponse

    return HttpClient.fetch(v2)
end