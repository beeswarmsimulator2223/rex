-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow
-- Decompile time: 8.04 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local RobloxSubscriptionFlowCompleteReason = require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)
local cleanupSubscriptionFlow = require(RobloxSubscriptionPurchaseApp.Actions.cleanupSubscriptionFlow)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local FFlagBustAvatarCacheAfterSubscriptionPurchase = require(RobloxSubscriptionPurchaseApp.Flags.FFlagBustAvatarCacheAfterSubscriptionPurchase)

local function v1(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: RobloxSubscriptionFlowCompleteReason (val)
    -- types: a1: boolean, a2: boolean, a3: boolean, a4: boolean
    if not a1 then
        return RobloxSubscriptionFlowCompleteReason.UpsellDismissed
    end

    if a2 then
        return RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded
    end

    if a3 and not a4 then
        return RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed
    end

    return RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted
end

local function emitCompletionTelemetry(a1)
    -- Line: 62
    -- upvalues: RobloxSubscriptionFlowCompleteReason (val), FFlagEnableSubscriptionPurchaseFlowEventIngest (val)
    -- upvalues: logSubscriptionPurchaseFlowEvent (val), logRobloxSubscriptionUpsellCounter (val)
    -- upvalues: RobloxSubscriptionUpsellTelemetry (val)
    if a1 == RobloxSubscriptionFlowCompleteReason.UpsellDismissed then
        if FFlagEnableSubscriptionPurchaseFlowEventIngest then
            logSubscriptionPurchaseFlowEvent("SubscriptionUpsellPurchaseDismissed")
        end

        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellDismissedCounter)
    elseif a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
        if FFlagEnableSubscriptionPurchaseFlowEventIngest then
            logSubscriptionPurchaseFlowEvent("SubscriptionUpsellPurchaseSucceeded")
        end

        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellPurchaseSucceededCounter)
    elseif a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed then
        if FFlagEnableSubscriptionPurchaseFlowEventIngest then
            logSubscriptionPurchaseFlowEvent("SubscriptionUpsellPurchaseFailed")
        end

        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellNativePurchasePollingTimeoutCounter)
    elseif a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted then
        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionPurchaseAttemptedCounter)
    end

    logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellFlowCompletedCounter)
end

return function(a1)
    -- Line: 94
    -- upvalues: RobloxSubscriptionStore (val), RobloxSubscriptionFlowCompleteReason (val), PromptState (val)
    -- upvalues: emitCompletionTelemetry (val), FFlagBustAvatarCacheAfterSubscriptionPurchase (val)
    -- upvalues: cleanupSubscriptionFlow (val)
    -- types: a1: boolean
    local v1 = RobloxSubscriptionStore.get()
    local v2 = v1.getDidTryPurchasing()
    local v3 = v1.getIsNativePurchase()
    local skipWaitingForPurchaseResult = (v1.getPurchaseFlowOptions()).skipWaitingForPurchaseResult
    local UpsellDismissed = if v2 then
        if not a1 then
            if not v3 then
                RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted
            else
                if skipWaitingForPurchaseResult or false then
                    RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted
                else
                    RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed
        else
            RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded
    else
        RobloxSubscriptionFlowCompleteReason.UpsellDismissed

    v1.setPromptState(PromptState.SubscriptionPurchaseCompleted)
    emitCompletionTelemetry(UpsellDismissed)

    if FFlagBustAvatarCacheAfterSubscriptionPurchase
        and UpsellDismissed == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
        pcall(function() -- Line: 118
            game:GetService("AvatarEditorService"):BustAvatarFetchCache()
        end)
    end

    v1.triggerOnFlowComplete(UpsellDismissed)
    cleanupSubscriptionFlow()
end