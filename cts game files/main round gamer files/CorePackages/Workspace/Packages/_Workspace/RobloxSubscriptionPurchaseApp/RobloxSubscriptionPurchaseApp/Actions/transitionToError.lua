-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.transitionToError
-- Decompile time: 5.21 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local HttpService = game:GetService("HttpService")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)

require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)

local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local RobloxSubscriptionLogger = require(RobloxSubscriptionPurchaseApp.Utils.RobloxSubscriptionLogger)

function transitionToError(a1, a2)
    -- Line: 23
    -- upvalues: RobloxSubscriptionStore (val), PromptState (val), FFlagTTOnboardingSheet (val)
    -- upvalues: RobloxSubscriptionLogger (val), logRobloxSubscriptionUpsellCounter (val)
    -- upvalues: RobloxSubscriptionUpsellTelemetry (val), FFlagEnableSubscriptionPurchaseFlowEventIngest (val)
    -- upvalues: logSubscriptionPurchaseFlowEvent (val), HttpService (val), RobloxPlusSheetKind (val)
    -- upvalues: FFlagPlusMembershipConfigChangeCheck (val)
    -- types: a2: string
    local v1 = RobloxSubscriptionStore.get()
    v1.setErrorReason(a1)
    v1.setPromptState(PromptState.Error)

    local v2 = if not FFlagTTOnboardingSheet then nil else v1.getPurchaseUIOptions()
    RobloxSubscriptionLogger.debug({
        message = "Transitioning to error state",
        errorReason = tostring(a1),
        originalContext = a2 or "Unknown",
    })

    logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionPurchaseErrorShownCounter)

    if FFlagEnableSubscriptionPurchaseFlowEventIngest then
        local v3 = {}
        local v4 = {error_reason = tostring(a1), original_context = a2 or ""}
        v4.sheet_kind = if not FFlagTTOnboardingSheet then
            nil
        else
            if not v2 then
                nil
            else
                if v2.sheetKind ~= RobloxPlusSheetKind.TT then nil else RobloxPlusSheetKind.TT
        v4.include_upgrades = if not FFlagPlusMembershipConfigChangeCheck then
            nil
        else
            if v1.getPurchaseFlowOptions().includeUpgrades ~= true then nil else true
        v3.event_metadata = HttpService:JSONEncode(v4)

        logSubscriptionPurchaseFlowEvent("SubscriptionPurchaseErrorShown", v3)
    end
end

return transitionToError