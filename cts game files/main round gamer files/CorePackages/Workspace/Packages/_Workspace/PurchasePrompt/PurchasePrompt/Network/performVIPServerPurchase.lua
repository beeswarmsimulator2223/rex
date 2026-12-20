-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performVIPServerPurchase
-- Decompile time: 2.11 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise = require(PurchasePrompt.Promise)
local IAPExperience = require(Parent.IAPExperience)

require(PurchasePrompt.types)

local parseVIPServerPurchaseError = require(PurchasePrompt.Utils.parseVIPServerPurchaseError)
local isEconomicRestrictionResponse = IAPExperience.Utility.isEconomicRestrictionResponse

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: isEconomicRestrictionResponse (val), Promise (val), parseVIPServerPurchaseError (val)
    -- upvalues: PurchaseError (val)
    -- types: a2: number
    return (a1.performVIPServerPurchase(a2, a3)):andThen(function(a1)
        -- Line: 13
        -- upvalues: isEconomicRestrictionResponse (upval), Promise (upval), parseVIPServerPurchaseError (upval)
        -- upvalues: PurchaseError (upval)
        if isEconomicRestrictionResponse(a1) then
            return Promise.reject(a1)
        end

        local v1 = parseVIPServerPurchaseError(a1)

        if PurchaseError.isMember(v1) then
            return Promise.reject(v1)
        end

        if type(a1) == "table" and type(a1.vipServerId) == "number" then
            return a1
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end