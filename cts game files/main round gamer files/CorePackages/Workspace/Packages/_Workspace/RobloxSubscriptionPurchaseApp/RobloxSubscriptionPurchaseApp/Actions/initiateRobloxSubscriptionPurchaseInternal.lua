-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.initiateRobloxSubscriptionPurchaseInternal
-- Decompile time: 39.32 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Promise = require(Parent.Promise)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)

require(RobloxSubscriptionPurchaseApp.types)
require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local createPaymentSession = require(RobloxSubscriptionPurchaseApp.Network.createPaymentSession)
local getRobloxSubscriptionProducts = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts)
local getRobloxSubscriptionProductsDirect = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProductsDirect)
local FFlagRobloxSubscriptionProductsDirectFetch = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxSubscriptionProductsDirectFetch)
local getAmpFeatureAccess = require(RobloxSubscriptionPurchaseApp.Network.getAmpFeatureAccess)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local FFlagRobloxPlusAmpSubscriptionCheck = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusAmpSubscriptionCheck)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FFlagPlusSubscribeDeepLinkIncludeUpgrades = require(Parent.SharedFlags).FFlagPlusSubscribeDeepLinkIncludeUpgrades
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local getRobloxSubscriptionMembershipConfig = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionMembershipConfig)
local resetPerFlowState = require(RobloxSubscriptionPurchaseApp.Actions.resetPerFlowState)
local RobloxSubscriptionSignals = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionSignals)
local fetchReferralEligibility = require(RobloxSubscriptionPurchaseApp.Network.fetchReferralEligibility)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local ReferralIneligibilityReason = require(RobloxSubscriptionPurchaseApp.Enums.ReferralIneligibilityReason)
local AmpAccessResponse = require(RobloxSubscriptionPurchaseApp.Enums.AmpAccessResponse)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local u120 = {}
u120[ReferralIneligibilityReason.RecipientSelfReferral] = ErrorReason.ReferralSelfReferral

function initiateRobloxSubscriptionPurchaseInternal(a1)
    -- Line: 51
    -- upvalues: logRobloxSubscriptionUpsellCounter (val), RobloxSubscriptionUpsellTelemetry (val)
    -- upvalues: RobloxSubscriptionStore (val), FFlagPlusMembershipConfigChangeCheck (val), resetPerFlowState (val)
    -- upvalues: getAppFeaturePolicies (val), transitionToError (val), ErrorReason (val), FFlagTTOnboardingSheet (val)
    -- upvalues: RobloxPlusSheetKind (val), PromptState (val), FFlagEnableSubscriptionPurchaseFlowEventIngest (val)
    -- upvalues: logSubscriptionPurchaseFlowEvent (val), createPaymentSession (val)
    -- upvalues: FFlagEnablePlusReferralLandingSheet (val), FFlagPlusSubscribeDeepLinkIncludeUpgrades (val)
    -- upvalues: FFlagRobloxSubscriptionProductsDirectFetch (val), getRobloxSubscriptionProductsDirect (val)
    -- upvalues: getRobloxSubscriptionProducts (val), FFlagRobloxPlusAmpSubscriptionCheck (val)
    -- upvalues: getAmpFeatureAccess (val), fetchReferralEligibility (val), RobloxSubscriptionSignals (val)
    -- upvalues: getRobloxSubscriptionMembershipConfig (val), Promise (val), AmpAccessResponse (val), u120 (val)
    logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellModalInitiatedCounter)

    local u7 = RobloxSubscriptionStore.get()

    if FFlagPlusMembershipConfigChangeCheck then
        resetPerFlowState()
    end

    local v1 = u7.getPurchaseUIOptions()
    local v2 = getAppFeaturePolicies().getDisableBlackbirdEntrypoints()

    if v1 ~= nil and v1.skipGuacPolicy then
        v2 = false
    end

    if v2 then
        transitionToError(ErrorReason.UnsupportedPlatform, "initiateRobloxSubscriptionPurchaseInternal")
        return
    end

    if FFlagTTOnboardingSheet and v1 and v1.sheetKind == RobloxPlusSheetKind.TT then
        u7.setPromptState(PromptState.SubscriptionPurchaseUIReady)
        return
    end

    u7.setPromptState(PromptState.SubscriptionPurchaseRequested)

    if FFlagEnableSubscriptionPurchaseFlowEventIngest then
        logSubscriptionPurchaseFlowEvent("SubscriptionUpsellModalOpen")
    end

    local v3 = createPaymentSession(a1)
    local v4 = if not FFlagEnablePlusReferralLandingSheet then nil else u7.getReferrerId()
    local u60 = if not v4 then nil else if not (v4 > 0) then nil else v4
    local v5 = if not FFlagPlusSubscribeDeepLinkIncludeUpgrades then
        nil
    else
        if not FFlagRobloxSubscriptionProductsDirectFetch then
            nil
        else
            u7.getPurchaseFlowOptions().includeUpgrades == true
    local v6 = if not FFlagRobloxSubscriptionProductsDirectFetch then
        getRobloxSubscriptionProducts()
    else
        getRobloxSubscriptionProductsDirect(u60, v5)
    local u87 = FFlagRobloxPlusAmpSubscriptionCheck

    if u87 then
        u87 = not v5
    end

    local v7 = {v3, v6}

    if u87 then
        table.insert(v7, (getAmpFeatureAccess()))
    end

    if FFlagEnablePlusReferralLandingSheet and u60 then
        table.insert(v7, (fetchReferralEligibility(u60)))
    end

    local u134 = nil

    if FFlagPlusMembershipConfigChangeCheck
        and v5
        and RobloxSubscriptionSignals.get().getHasRobloxSubscription() then
        table.insert(v7, (getRobloxSubscriptionMembershipConfig()))

        u134 = #v7
    end

    ;(Promise.all(v7)):andThen(
        function(a1)
            -- Line: 121
            -- upvalues: u87 (val), AmpAccessResponse (upval), transitionToError (upval), ErrorReason (upval)
            -- upvalues: FFlagEnablePlusReferralLandingSheet (upval), u60 (val), u120 (upval), u134 (ref), u7 (val)
            -- upvalues: PromptState (upval)
            local v1 = a1[1]
            local v2 = a1[2]

            if u87 and a1[3] == AmpAccessResponse.Granted then
                transitionToError(ErrorReason.AlreadySubscribed, "initiateRobloxSubscriptionPurchaseInternal")
                return
            end

            if FFlagEnablePlusReferralLandingSheet and u60 then
                local v3 = a1[if not u87 then 3 else 4]

                if not v3.eligible then
                    local ReferralIneligible = u120[v3.reason] or ErrorReason.ReferralIneligible
                    transitionToError(ReferralIneligible, "initiateRobloxSubscriptionPurchaseInternal")

                    return
                end
            end

            if u134 then
                local v4 = a1[u134]

                if v4 == nil then
                    transitionToError(ErrorReason.GenericError, "initiateRobloxSubscriptionPurchaseInternal")
                    return
                end

                u7.setMembershipConfigSnapshot(v4)
            end

            u7.setPaymentSessionId(v1)

            if not (#v2 > 0) then
                transitionToError(ErrorReason.AlreadySubscribed, "initiateRobloxSubscriptionPurchaseInternal")
                return
            end

            u7.setRobloxSubscriptionProduct(v2[1])
            u7.setPromptState(PromptState.SubscriptionPurchaseUIReady)
        end,
        function(a1) -- Line: 167; upvalues: transitionToError (upval), ErrorReason (upval)
            transitionToError(ErrorReason.GenericError, "initiateRobloxSubscriptionPurchaseInternal")
        end
    )
end

return initiateRobloxSubscriptionPurchaseInternal