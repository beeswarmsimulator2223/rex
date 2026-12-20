-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performPurchase
-- Decompile time: 3.67 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Constants = require(PurchasePrompt.Misc.Constants)
local Promise = require(PurchasePrompt.Promise)
local isGenericChallengeResponse = require(PurchasePrompt.Utils.isGenericChallengeResponse)
local Parent = PurchasePrompt.Parent
local isEconomicRestrictionResponse = require(Parent.IAPExperience).Utility.isEconomicRestrictionResponse
local SharedFlags = require(Parent.SharedFlags)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = SharedFlags.FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = SharedFlags.EngineFeatureEnablePurchasePayload
local FFlagEnablePriceChangedErrorHandling = require(PurchasePrompt.Flags.FFlagEnablePriceChangedErrorHandling)
local FFlagPurchasePromptHandleEngineGcsChallenges = require(PurchasePrompt.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 21
    -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
    -- upvalues: EngineFeatureEnablePurchasePayload (val), Promise (val), Constants (val), PurchaseError (val)
    -- upvalues: isGenericChallengeResponse (val), isEconomicRestrictionResponse (val)
    -- upvalues: FFlagEnablePriceChangedErrorHandling (val), FFlagPurchasePromptHandleEngineGcsChallenges (val)
    return (a1.performPurchase(a2, a3, a4, a5, a6, a7, a8, a9, a10, if not FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then nil else a11, if not EngineFeatureEnablePurchasePayload then nil else a12, a13)):andThen(
        function(a1)
            -- Line: 51
            -- upvalues: Promise (upval), Constants (upval), PurchaseError (upval), isGenericChallengeResponse (upval)
            -- upvalues: isEconomicRestrictionResponse (upval), FFlagEnablePriceChangedErrorHandling (upval)
            if not a1.purchased and a1.reason ~= "AlreadyOwned" then
                if a1.reason == Constants.PurchaseFailureReason.EconomyDisabled then
                    return Promise.reject(PurchaseError.PurchaseDisabled)
                end

                if a1.reason == Constants.PurchaseFailureReason.TwoStepVerificationRequired
                    or a1.transactionStatus == 24 then
                    return Promise.reject(PurchaseError.TwoFactorNeeded)
                end

                if isGenericChallengeResponse(a1) or isEconomicRestrictionResponse(a1) then
                    return Promise.reject(a1)
                end

                if FFlagEnablePriceChangedErrorHandling
                    and a1.reason == Constants.PurchaseFailureReason.PriceChanged then
                    return Promise.reject(PurchaseError.PriceChanged)
                end

                return Promise.reject(PurchaseError.UnknownFailure)
            end

            return Promise.resolve(a1)
        end,
        function(a1)
            -- Line: 79
            -- upvalues: Promise (upval), FFlagPurchasePromptHandleEngineGcsChallenges (upval), PurchaseError (upval)
            return Promise.reject(if not FFlagPurchasePromptHandleEngineGcsChallenges then PurchaseError.UnknownFailure else if a1 ~= PurchaseError.ChallengeCancelled then PurchaseError.UnknownFailure else a1)
        end
    )
end