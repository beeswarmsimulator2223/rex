-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.getBalanceRequest
-- Decompile time: 1.49 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local ContentProvider = game:GetService("ContentProvider")
local HttpRequest = require(CurrencyTransfers.NetworkRequests.HttpRequest)

local function getEconomyUserCurrencyUrl() -- Line: 10; upvalues: ContentProvider (val)
    return string.gsub(string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:"), "https://www.", "https://economy.")
        .. "v1/user/currency"
end

return function(a1, a2) -- Line: 18; upvalues: HttpRequest (val), getEconomyUserCurrencyUrl (val)
    local v1 = if a2 == nil then HttpRequest.new(a1) else HttpRequest.fromNetworkImpl(a2)
    return (v1:get((getEconomyUserCurrencyUrl()))):andThen(function(a1) -- Line: 23
        local robux = if a1.robux == nil then a1.Robux else a1.robux
        return robux or 0
    end)
end