-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.launchSubscriptionPurchase
-- Decompile time: 18.37 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local SetEconomicRestrictionError = require(PurchasePrompt.Actions.SetEconomicRestrictionError)
local PurchaseCompleteRecieved = require(PurchasePrompt.Actions.PurchaseCompleteRecieved)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local performSubscriptionPurchase = require(PurchasePrompt.Network.performSubscriptionPurchase)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Network = require(PurchasePrompt.Services.Network)
local Thunk = require(PurchasePrompt.Thunk)
local hideWindow = require(PurchasePrompt.Thunks.hideWindow)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local IAPExperience = require(Parent.IAPExperience)
local isErrorReasonPrefixWithEconomicRestrictions = IAPExperience.Utility.isErrorReasonPrefixWithEconomicRestrictions
local parseErrorReasonToEconomicRestriction = IAPExperience.Utility.parseErrorReasonToEconomicRestriction
local u56 = {ExternalSettings, Network}

return function(a1)
    -- Line: 23
    -- upvalues: Thunk (val), u56 (val), ExternalSettings (val), Network (val), PurchaseCompleteRecieved (val)
    -- upvalues: hideWindow (val), performSubscriptionPurchase (val), isErrorReasonPrefixWithEconomicRestrictions (val)
    -- upvalues: parseErrorReasonToEconomicRestriction (val), SetEconomicRestrictionError (val), ErrorOccurred (val)
    -- upvalues: PurchaseError (val), SetPromptState (val), PromptState (val)
    return Thunk.new(
        script.Name,
        u56,
        function(a1_2, a2)
            -- Line: 24
            -- upvalues: ExternalSettings (upval), Network (upval), PurchaseCompleteRecieved (upval), hideWindow (upval)
            -- upvalues: performSubscriptionPurchase (upval), a1 (val)
            -- upvalues: isErrorReasonPrefixWithEconomicRestrictions (upval)
            -- upvalues: parseErrorReasonToEconomicRestriction (upval), SetEconomicRestrictionError (upval)
            -- upvalues: ErrorOccurred (upval), PurchaseError (upval), SetPromptState (upval), PromptState (upval)
            local v1 = a2[ExternalSettings]
            local v2 = a2[Network]

            if v1.isStudio() then
                a1_2:dispatch((PurchaseCompleteRecieved()))
                a1_2:dispatch((hideWindow()))

                return nil
            end

            ;(performSubscriptionPurchase(v2, a1_2:getState().promptRequest.id, a1)):catch(function(a1)
                -- Line: 35
                -- upvalues: isErrorReasonPrefixWithEconomicRestrictions (upval)
                -- upvalues: parseErrorReasonToEconomicRestriction (upval), a1_2 (val)
                -- upvalues: SetEconomicRestrictionError (upval), ErrorOccurred (upval), PurchaseError (upval)
                if not isErrorReasonPrefixWithEconomicRestrictions(a1) then
                    a1_2:dispatch((ErrorOccurred(a1)))
                    return
                end

                local v1 = parseErrorReasonToEconomicRestriction(a1)
                a1_2:dispatch((SetEconomicRestrictionError(v1.violationType, v1.timeoutMinutes)))
                a1_2:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))
            end)

            a1_2:dispatch((SetPromptState(PromptState.UpsellInProgress)))
            a1_2:dispatch((hideWindow()))

            return nil
        end
    )
end