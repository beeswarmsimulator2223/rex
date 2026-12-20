-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.initiateTransferRequest
-- Decompile time: 3.04 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local UrlBuilder = require(Parent.UrlBuilder)
local t = require(Parent.t)
local Promise = require(Parent.Promise)
local InitiateTransferModel = require(CurrencyTransfers.Models.InitiateTransferModel)
local HttpRequest = require(CurrencyTransfers.NetworkRequests.HttpRequest)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local u33 = UrlBuilder.UrlBuilder.new({path = "transfer/v1/robux-transfer/initiate-transfer", base = UrlBuilder.UrlBase.APIS})()
local u40 = t.strictInterface({recipientId = t.number, transferOrigination = t.optional(t.string)})

return function(a1, a2, a3)
    -- Line: 32
    -- upvalues: u40 (val), HttpRequest (val), TransferOrigination (val), u33 (val), InitiateTransferModel (val)
    -- upvalues: Promise (val)
    assert((u40(a1)))

    local v1 = if a3 == nil then HttpRequest.new(a2) else HttpRequest.fromNetworkImpl(a3)
    local transferOrigination = a1.transferOrigination or TransferOrigination.Unknown
    local v2 = TransferOrigination.toEnumInteger[transferOrigination]
        or TransferOrigination.toEnumInteger[TransferOrigination.Unknown]

    return ((v1:post(
        u33,
        {recipientId = a1.recipientId, transferOrigin = v2}
    )):andThen(function(a1) -- Line: 49; upvalues: InitiateTransferModel (upval)
        return InitiateTransferModel.format(a1)
    end)):catch(function(a1) -- Line: 52; upvalues: Promise (upval)
        return Promise.reject(a1)
    end)
end