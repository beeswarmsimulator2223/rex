-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performDevProductEdpPurchase
-- Decompile time: 4.88 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
game:GetService("HttpService")

local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Http = require(Parent.Http)
local ArgCheck = require(Parent.ArgCheck)
local Promise = require(PurchasePrompt.Promise)
local IAPExperience = require(Parent.IAPExperience)
local Logging = require(Parent.AppCommonLib).Logging
local Url = Http.Url
local PerformFetch = Http.PerformFetch
local isEconomicRestrictionResponse = IAPExperience.Utility.isEconomicRestrictionResponse
local parseDevProductPurchaseError = require(PurchasePrompt.Utils.parseDevProductPurchaseError)
local FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase = require(Parent.SharedFlags).FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase

require(PurchasePrompt.types)

local u46 = {}

function u46.new() -- Line: 32
    return {
        price = 0,
        productId = 0,
        purchased = false,
        receipt = "",
        success = false,
        transactionStatus = "",
    }
end

function u46.fromJsonData(a1) -- Line: 43; upvalues: u46 (val), ArgCheck (val)
    local v1 = u46.new()
    ArgCheck.isType(a1, "table", "PurchaseDeveloperProductModel.fromJsonData's jsonData")
    ArgCheck.isType(a1.price, "number", "PurchaseDeveloperProductModel.fromJsonData's jsonData.price")
    ArgCheck.isType(a1.productId, "number", "PurchaseDeveloperProductModel.fromJsonData's jsonData.productId")
    ArgCheck.isType(a1.purchased, "boolean", "PurchaseDeveloperProductModel.fromJsonData's jsonData.purchased")
    ArgCheck.isTypeOrNil(a1.receipt, "string", "PurchaseDeveloperProductModel.fromJsonData's jsonData.receipt")
    ArgCheck.isTypeOrNil(a1.success, "boolean", "PurchaseDeveloperProductModel.fromJsonData's jsonData.success")
    ArgCheck.isTypeOrNil(a1.transactionStatus, "string", "PurchaseDeveloperProductModel.fromJsonData's jsonData.transactionStatus")

    v1.price = a1.price
    v1.productId = a1.productId
    v1.purchased = a1.purchased == true
    v1.receipt = a1.receipt
    v1.success = a1.success == true
    v1.transactionStatus = a1.transactionStatus

    return v1
end

return function(a1, a2, a3)
    -- Line: 68
    -- upvalues: Logging (val), Promise (val), PurchaseError (val), isEconomicRestrictionResponse (val)
    -- upvalues: FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (val)
    -- upvalues: parseDevProductPurchaseError (val), u46 (val)
    -- types: a2: number
    return (a1.performDevProductEdpPurchase(a2, a3)):andThen(
        function(a1)
            -- Line: 69
            -- upvalues: Logging (upval), Promise (upval), PurchaseError (upval), isEconomicRestrictionResponse (upval)
            -- upvalues: FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (upval)
            -- upvalues: parseDevProductPurchaseError (upval), u46 (upval)
            local v1

            if type(a1) ~= "table" then
                Logging.warn("Response from PurchaseDeveloperProduct is malformed!")
                return Promise.reject(PurchaseError.UnknownFailure)
            end

            if isEconomicRestrictionResponse(a1) then
                return Promise.reject(a1)
            end

            if FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase then
                v1 = parseDevProductPurchaseError(a1)

                if v1 == PurchaseError.PendingProductsLimitExceeded then
                    return Promise.reject(v1)
                end
            end

            v1 = u46.fromJsonData(a1)

            if v1.purchased then
                return Promise.resolve(v1)
            end

            return Promise.reject(PurchaseError.UnknownFailure)
        end,
        function(a1) -- Line: 94; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end