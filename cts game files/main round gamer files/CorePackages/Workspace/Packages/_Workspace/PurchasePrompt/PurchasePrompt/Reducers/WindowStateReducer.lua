-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.WindowStateReducer
-- Decompile time: 5.89 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local StartPurchase = require(PurchasePrompt.Actions.StartPurchase)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local SetWindowState = require(PurchasePrompt.Actions.SetWindowState)
local WindowState = require(PurchasePrompt.Enums.WindowState)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local createReducer = Rodux.createReducer
local Hidden = WindowState.Hidden
local v1 = {}

v1[SetPromptState.name] = function(a1, a2) -- Line: 18; upvalues: PromptState (val), WindowState (val)
    if a2.promptState == PromptState.None then
        return WindowState.Hidden
    end

    return WindowState.Shown
end

v1[SetWindowState.name] = function(a1, a2) -- Line: 25
    return a2.state
end

v1[ErrorOccurred.name] = function(a1, a2) -- Line: 28; upvalues: WindowState (val)
    return WindowState.Shown
end

v1[StartPurchase.name] = function(a1, a2) -- Line: 31; upvalues: WindowState (val)
    return WindowState.Shown
end

v1[PromptNativeUpsellSuggestions.name] = function(a1, a2) -- Line: 34; upvalues: WindowState (val)
    return WindowState.Shown
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 37; upvalues: WindowState (val)
    return WindowState.Hidden
end

return createReducer(Hidden, v1)