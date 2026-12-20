-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.processTransferRequest
-- Decompile time: 2.57 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local t = require(Parent.t)
local Promise = require(Parent.Promise)
local ProcessTransferModel = require(CurrencyTransfers.Models.ProcessTransferModel)
local HttpRequest = require(CurrencyTransfers.NetworkRequests.HttpRequest)
local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

local function processTransferUrl(a1) -- Line: 21; upvalues: UrlBuilder (val), UrlBase (val); types: a1: string
    return UrlBuilder.new({base = UrlBase.APIS, path = ("transfer/v1/robux-transfer/process-transfer/%*"):format(a1)})()
end

local u30 = t.strictInterface({transferRequestId = t.string, robuxAmount = t.number})

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: u30 (val), HttpRequest (val), UrlBuilder (val), UrlBase (val), ProcessTransferModel (val)
    -- upvalues: Promise (val)
    assert((u30(a1)))

    local v1 = if a3 == nil then HttpRequest.new(a2) else HttpRequest.fromNetworkImpl(a3)

    return ((v1:post(
        UrlBuilder.new({
            base = UrlBase.APIS,
            path = ("transfer/v1/robux-transfer/process-transfer/%*"):format(a1.transferRequestId),
        })(),
        {robuxAmount = a1.robuxAmount}
    )):andThen(function(a1) -- Line: 43; upvalues: ProcessTransferModel (upval)
        return ProcessTransferModel.format(a1)
    end)):catch(function(a1) -- Line: 46; upvalues: Promise (upval)
        return Promise.reject(a1)
    end)
end