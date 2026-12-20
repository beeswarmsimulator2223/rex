-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performExperiencePurchase
-- Decompile time: 3.80 ms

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

require(PurchasePrompt.types)

local u38 = {}

function u38.new() -- Line: 34
    return {
        purchased = false,
        productId = 0,
        reason = "",
        title = "",
        showDivId = "",
        shortfallPrice = 0,
        statusCode = 0,
    }
end

function u38.fromJsonData(a1) -- Line: 46; upvalues: u38 (val), ArgCheck (val)
    local v1 = u38.new()
    ArgCheck.isType(a1, "table", "PurchaseExperienceProduct.fromJsonData's jsonData")
    ArgCheck.isType(a1.purchased, "boolean", "PurchaseExperienceProduct.fromJsonData's jsonData.purchased")
    ArgCheck.isType(a1.productId, "number", "PurchaseExperienceProduct.fromJsonData's jsonData.productId")
    ArgCheck.isTypeOrNil(a1.reason, "string", "PurchaseExperienceProduct.fromJsonData's jsonData.reason")
    ArgCheck.isTypeOrNil(a1.title, "string", "PurchaseProduct.fromJsonData's jsonData.title")
    ArgCheck.isTypeOrNil(a1.showDivId, "string", "PurchaseProduct.fromJsonData's jsonData.showDivId")
    ArgCheck.isTypeOrNil(a1.shortfallPrice, "number", "PurchaseProduct.fromJsonData's jsonData.shortfallPrice")
    ArgCheck.isTypeOrNil(a1.statusCode, "number", "PurchaseProduct.fromJsonData's jsonData.statusCode")

    v1.purchased = a1.purchased == true
    v1.productId = tonumber(a1.productId)
    v1.reason = a1.reason
    v1.title = a1.title
    v1.showDivId = a1.showDivId
    v1.shortfallPrice = a1.shortfallPrice
    v1.statusCode = a1.statusCode

    return v1
end

return function(a1, a2, a3)
    -- Line: 69
    -- upvalues: Logging (val), Promise (val), PurchaseError (val), isEconomicRestrictionResponse (val), u38 (val)
    -- types: a2: number
    return (a1.performExperiencePurchase(a2, a3)):andThen(
        function(a1)
            -- Line: 70
            -- upvalues: Logging (upval), Promise (upval), PurchaseError (upval), isEconomicRestrictionResponse (upval)
            -- upvalues: u38 (upval)
            if type(a1) ~= "table" then
                Logging.warn("Response from performExperiencePurchase is malformed!")
                return Promise.reject(PurchaseError.UnknownFailure)
            end

            if isEconomicRestrictionResponse(a1) then
                return Promise.reject(a1)
            end

            local v1 = u38.fromJsonData(a1)

            if v1.purchased then
                return Promise.resolve(v1)
            end

            if v1.reason and v1.reason == "InsufficientFunds" then
                return Promise.reject(PurchaseError.NotEnoughRobux)
            end

            return Promise.reject(PurchaseError.UnknownFailure)
        end,
        function(a1) -- Line: 93; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end