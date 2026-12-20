-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.PreviewSpecs.fetchPreviewSpecs
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local resolveAcpUrl = require(script.Parent.Parent.Env.resolveAcpUrl)
local decodePreviewSpecs = require(script.Parent.decodePreviewSpecs)

require(script.Parent.PreviewSpecsTypes)

local function getDefaultBaseUrl() -- Line: 21; upvalues: resolveAcpUrl (val), UrlBase (val)
    local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber

    if sitetestNumber ~= nil then
        return (("https://apis.sitetest%*.robloxlabs.com"):format(sitetestNumber))
    end

    return UrlBase.APIS
end

return function(a1)
    -- Line: 29
    -- upvalues: HttpClient (val), resolveAcpUrl (val), UrlBase (val), decodePreviewSpecs (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local fetch = HttpClient.fetch
    local v2 = {
        method = "GET",
        analyticsKey = "build-preview-specs.get",
        retry = false,
        network = v1.network,
    }
    local baseUrl = v1.baseUrl

    if not baseUrl then
        local sitetestNumber = resolveAcpUrl.resolveCreatorAgentAcp().sitetestNumber
        baseUrl = if sitetestNumber == nil then
            UrlBase.APIS
        else
            ("https://apis.sitetest%*.robloxlabs.com"):format(sitetestNumber)
    end

    v2.url = baseUrl .. "/build-internal-dashboard-api/v1/preview-specs"
    v2.decode = decodePreviewSpecs

    return HttpClient.asPromise((fetch(v2)))
end