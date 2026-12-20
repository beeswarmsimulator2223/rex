-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore
-- Decompile time: 10.42 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Signals = require(Parent.Signals)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)

require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)
require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
require(RobloxSubscriptionPurchaseApp.types)

local u28 = nil

local function u29() -- Line: 64; upvalues: Signals (val), PromptState (val)
    local v1, v2 = Signals.createSignal(PromptState.Unspecified)
    local u9, v3 = Signals.createSignal(nil)
    local v4, v5 = Signals.createSignal(false)
    local v6, v7 = Signals.createSignal({})
    local v8, v9 = Signals.createSignal("")
    local v10, v11 = Signals.createSignal(false)
    local v12, v13 = Signals.createSignal({})
    local v14, v15 = Signals.createSignal({})
    local v16, v17 = Signals.createSignal(nil)
    local v18, v19 = Signals.createSignal(nil)
    local v20 = Signals.createComputed(function(a1) -- Line: 77; upvalues: u9 (val)
        local v1 = u9(a1)
        return v1 and v1.ProductKey and v1.ProductKey.Id or ""
    end)
    local u55 = nil
    local u56 = nil
    local u57 = nil
    local u58 = nil
    local u59 = nil

    return {
        getPromptState = v1,
        setPromptState = v2,
        getRobloxSubscriptionProduct = u9,
        setRobloxSubscriptionProduct = v3,
        getPurchaseFlowOptions = v14,
        setPurchaseFlowOptions = v15,
        getDidTryPurchasing = v4,
        setDidTryPurchasing = v5,
        getPaymentSessionId = v8,
        setPaymentSessionId = v9,
        getEntryContext = v12,
        setEntryContext = v13,
        getErrorReason = v16,
        setErrorReason = v17,
        getReferrerId = v18,
        setReferrerId = v19,
        setOnFlowComplete = function(a1) -- Line: 90; upvalues: u55 (ref); types: a1: function?
            u55 = a1
        end,
        triggerOnFlowComplete = function(a1) -- Line: 94; upvalues: u55 (ref)
            if u55 then
                u55(a1)
            end
        end,
        getPurchaseUIOptions = v6,
        setPurchaseUIOptions = v7,
        getIsNativePurchase = v10,
        setIsNativePurchase = v11,
        getRobloxSubscriptionProductId = v20,
        setOnUnmountUI = function(a1) -- Line: 126; upvalues: u56 (ref); types: a1: function?
            u56 = a1
        end,
        triggerUnmountUI = function() -- Line: 130; upvalues: u56 (ref)
            if u56 then
                u56()

                u56 = nil
            end
        end,
        setOnBackButtonActivated = function(a1) -- Line: 100; upvalues: u57 (ref); types: a1: function?
            u57 = a1
        end,
        triggerOnBackButtonActivated = function() -- Line: 104; upvalues: u57 (ref)
            if u57 then
                u57()
            end
        end,
        setOnCtaOverride = function(a1) -- Line: 110; upvalues: u58 (ref)
            u58 = a1
        end,
        getOnCtaOverride = function() -- Line: 114; upvalues: u58 (ref)
            return u58
        end,
        setMembershipConfigSnapshot = function(a1) -- Line: 118; upvalues: u59 (ref)
            u59 = a1
        end,
        getMembershipConfigSnapshot = function() -- Line: 122; upvalues: u59 (ref)
            return u59
        end,
    }
end

return {
    get = function() -- Line: 174; upvalues: u28 (ref), Signals (val), u29 (val)
        if u28 == nil then
            u28 = Signals.createComputed(u29)(false)
        end

        return u28
    end,
    cleanup = function() -- Line: 181; upvalues: u28 (ref)
        u28 = nil
    end,
}