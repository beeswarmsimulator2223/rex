-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.getTransferRequestByIdRequest
-- Decompile time: 2.14 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local t = require(Parent.t)
local Promise = require(Parent.Promise)
local GetTransferByIdModel = require(CurrencyTransfers.Models.GetTransferByIdModel)
local HttpRequest = require(CurrencyTransfers.NetworkRequests.HttpRequest)
local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

local function getTransferByIdUrl(a1) -- Line: 20; upvalues: UrlBuilder (val), UrlBase (val); types: a1: string
    return UrlBuilder.new({base = UrlBase.APIS, path = ("transfer/v1/robux-transfer/transfer/%*"):format(a1)})()
end

local u29 = t.strictInterface({transferRequestId = t.string})

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: u29 (val), HttpRequest (val), getTransferByIdUrl (val), GetTransferByIdModel (val), Promise (val)
    assert((u29(a1)))

    local v1 = if a3 == nil then HttpRequest.new(a2) else HttpRequest.fromNetworkImpl(a3)

    return ((v1:get((getTransferByIdUrl(a1.transferRequestId)))):andThen(function(a1)
        -- Line: 39
        -- upvalues: GetTransferByIdModel (upval)
        return GetTransferByIdModel.format(a1)
    end)):catch(function(a1) -- Line: 42; upvalues: Promise (upval)
        return Promise.reject(a1)
    end)
end