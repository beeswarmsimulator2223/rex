-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performPurchaseV2
-- Decompile time: 3.50 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Constants = require(Parent.Misc.Constants)
local Promise = require(Parent.Promise)
local isGenericChallengeResponse = require(Parent.Utils.isGenericChallengeResponse)
local Parent_2 = Parent.Parent
local isEconomicRestrictionResponse = require(Parent_2.IAPExperience).Utility.isEconomicRestrictionResponse
local FFlagEnablePriceChangedErrorHandling = require(Parent.Flags.FFlagEnablePriceChangedErrorHandling)
local FFlagPurchasePromptHandleEngineGcsChallenges = require(Parent.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 18
    -- upvalues: Promise (val), Constants (val), PurchaseError (val), isGenericChallengeResponse (val)
    -- upvalues: isEconomicRestrictionResponse (val), FFlagEnablePriceChangedErrorHandling (val)
    -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (val)
    return (a1.performPurchaseV2(a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)):andThen(
        function(a1)
            -- Line: 46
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
            -- Line: 74
            -- upvalues: Promise (upval), FFlagPurchasePromptHandleEngineGcsChallenges (upval), PurchaseError (upval)
            return Promise.reject(if not FFlagPurchasePromptHandleEngineGcsChallenges then PurchaseError.UnknownFailure else if a1 ~= PurchaseError.ChallengeCancelled then PurchaseError.UnknownFailure else a1)
        end
    )
end