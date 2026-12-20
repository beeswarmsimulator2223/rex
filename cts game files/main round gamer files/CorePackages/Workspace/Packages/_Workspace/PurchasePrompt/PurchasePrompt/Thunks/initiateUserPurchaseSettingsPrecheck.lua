-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiateUserPurchaseSettingsPrecheck
-- Decompile time: 14.05 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local Network = require(PurchasePrompt.Services.Network)
local checkUserPurchaseSettings = require(PurchasePrompt.Network.checkUserPurchaseSettings)
local getUpsellFlow = require(PurchasePrompt.NativeUpsell.getUpsellFlow)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local SetEconomicRestrictionError = require(PurchasePrompt.Actions.SetEconomicRestrictionError)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Thunk = require(PurchasePrompt.Thunk)
local initiatePurchasePrecheck = require(PurchasePrompt.Thunks.initiatePurchasePrecheck)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local IAPExperience = require(Parent.IAPExperience)
local CheckUserPurchaseSettingsFailureReason = IAPExperience.Enums.CheckUserPurchaseSettingsFailureReason
local mapCheckUserPurchaseSettingsFailureReasonToViolationType = IAPExperience.Utility.mapCheckUserPurchaseSettingsFailureReasonToViolationType
local EconomicRestrictionsViolationType = IAPExperience.Enums.EconomicRestrictionsViolationType
local u66 = {Analytics, Network, ExternalSettings}

local function validateResult(a1)
    -- Line: 32
    -- upvalues: mapCheckUserPurchaseSettingsFailureReasonToViolationType (val), EconomicRestrictionsViolationType (val)
    if a1 == nil then
        return false
    end

    local v1 = true

    if a1.isEligible ~= nil then
        v1 = a1.failureReason == nil
    end

    local v2 = false

    if (mapCheckUserPurchaseSettingsFailureReasonToViolationType(a1.failureReason))
        ~= EconomicRestrictionsViolationType.None then
        v2 = a1.expirationTimeInMinutes ~= nil
    end

    if v1 and not v2 then
        return false
    end

    return true
end

return function()
    -- Line: 55
    -- upvalues: Thunk (val), u66 (val), Network (val), Analytics (val), ExternalSettings (val)
    -- upvalues: initiatePurchasePrecheck (val), getUpsellFlow (val), UpsellFlow (val), checkUserPurchaseSettings (val)
    -- upvalues: mapCheckUserPurchaseSettingsFailureReasonToViolationType (val), EconomicRestrictionsViolationType (val)
    -- upvalues: ErrorOccurred (val), PurchaseError (val), CheckUserPurchaseSettingsFailureReason (val)
    -- upvalues: SetPromptState (val), PromptState (val), SetEconomicRestrictionError (val)
    return Thunk.new(
        script.Name,
        u66,
        function(a1, a2)
            -- Line: 56
            -- upvalues: Network (upval), Analytics (upval), ExternalSettings (upval), initiatePurchasePrecheck (upval)
            -- upvalues: getUpsellFlow (upval), UpsellFlow (upval), checkUserPurchaseSettings (upval)
            -- upvalues: mapCheckUserPurchaseSettingsFailureReasonToViolationType (upval)
            -- upvalues: EconomicRestrictionsViolationType (upval), ErrorOccurred (upval), PurchaseError (upval)
            -- upvalues: CheckUserPurchaseSettingsFailureReason (upval), SetPromptState (upval), PromptState (upval)
            -- upvalues: SetEconomicRestrictionError (upval)
            local v1 = a2[Network]
            local u5 = a2[Analytics]
            local v2 = a2[ExternalSettings]

            if v2.isStudio() or (getUpsellFlow(v2.getPlatform())) == UpsellFlow.Web then
                return a1:dispatch((initiatePurchasePrecheck()))
            end

            return ((checkUserPurchaseSettings(v1)):andThen(function(a1_2)
                -- Line: 75
                -- upvalues: mapCheckUserPurchaseSettingsFailureReasonToViolationType (upval)
                -- upvalues: EconomicRestrictionsViolationType (upval), a1 (val), ErrorOccurred (upval)
                -- upvalues: PurchaseError (upval), initiatePurchasePrecheck (upval)
                -- upvalues: CheckUserPurchaseSettingsFailureReason (upval), u5 (val), SetPromptState (upval)
                -- upvalues: PromptState (upval), SetEconomicRestrictionError (upval)
                local v1, v2

                if a1_2 ~= nil then
                    v2 = true

                    if a1_2.isEligible ~= nil then
                        v2 = a1_2.failureReason == nil
                    end

                    local v3 = false

                    if (mapCheckUserPurchaseSettingsFailureReasonToViolationType(a1_2.failureReason))
                        ~= EconomicRestrictionsViolationType.None then
                        v3 = a1_2.expirationTimeInMinutes ~= nil
                    end

                    v1 = if not v2 then true else if v3 then true else false
                else
                    v1 = false
                end

                if not v1 then
                    return a1:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
                end

                if a1_2.isEligible == true then
                    return a1:dispatch((initiatePurchasePrecheck()))
                end

                v1 = mapCheckUserPurchaseSettingsFailureReasonToViolationType(a1_2.failureReason)
                v2 = v1 ~= EconomicRestrictionsViolationType.None

                if a1_2.failureReason == CheckUserPurchaseSettingsFailureReason.PurchaseNotEnabled then
                    u5.signalUserSettingEligibilityModal("PurchaseNotEnabled")
                    return a1:dispatch((SetPromptState(PromptState.EnablePurchaseVPCModal)))
                end

                if a1_2.failureReason == CheckUserPurchaseSettingsFailureReason.SpendLimitExceeded then
                    return a1:dispatch((initiatePurchasePrecheck()))
                end

                if v2 and a1_2.expirationTimeInMinutes ~= nil then
                    u5.signalEconomicRestrictionError(v1, a1_2.expirationTimeInMinutes)
                    a1:dispatch((SetEconomicRestrictionError(v1, a1_2.expirationTimeInMinutes)))

                    return a1:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))
                end

                return a1:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
            end)):catch(function(a1_2) -- Line: 116; upvalues: a1 (val), ErrorOccurred (upval), PurchaseError (upval)
                return a1:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
            end)
        end
    )
end