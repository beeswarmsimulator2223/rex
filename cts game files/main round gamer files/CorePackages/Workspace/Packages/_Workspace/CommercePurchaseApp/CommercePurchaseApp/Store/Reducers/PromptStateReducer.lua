-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Reducers.PromptStateReducer
-- Decompile time: 4.02 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local Rodux = require(Parent.Rodux)
local CommercePurchasePromptStateEnum = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local CommercePurchaseEnded = require(CommercePurchaseApp.Store.Actions.CommercePurchaseEnded)
local CommercePurchaseFailed = require(CommercePurchaseApp.Store.Actions.CommercePurchaseFailed)
local CommercePurchaseStarted = require(CommercePurchaseApp.Store.Actions.CommercePurchaseStarted)
local CommercePurchaseCheckout = require(CommercePurchaseApp.Store.Actions.CommercePurchaseCheckout)

require(CommercePurchaseApp.Store.Types)

local function createInitialState() -- Line: 20; upvalues: CommercePurchasePromptStateEnum (val)
    return {promptState = CommercePurchasePromptStateEnum.None}
end

local createReducer = Rodux.createReducer
local v1 = {promptState = CommercePurchasePromptStateEnum.None}
local v2 = {}

v2[CommercePurchaseEnded.name] = function(a1, a2) -- Line: 27; upvalues: CommercePurchasePromptStateEnum (val)
    return {promptState = CommercePurchasePromptStateEnum.None}
end

v2[CommercePurchaseFailed.name] = function(a1, a2) -- Line: 30; upvalues: CommercePurchasePromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.errorCode = a2.errorCode
    v1.promptState = CommercePurchasePromptStateEnum.Error

    return v1
end

v2[CommercePurchaseStarted.name] = function(a1, a2) -- Line: 36; upvalues: CommercePurchasePromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.promptState = CommercePurchasePromptStateEnum.Started
    v1.commerceProductId = a2.commerceProductId

    return v1
end

v2[CommercePurchaseCheckout.name] = function(a1, a2) -- Line: 42; upvalues: CommercePurchasePromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.promptState = CommercePurchasePromptStateEnum.Checkout
    v1.checkoutSessionId = a2.checkoutSessionId

    return v1
end

return (createReducer(v1, v2))