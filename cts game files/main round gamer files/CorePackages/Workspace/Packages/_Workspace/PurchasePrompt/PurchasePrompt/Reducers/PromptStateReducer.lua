-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PromptStateReducer
-- Decompile time: 2.89 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local StartPurchase = require(PurchasePrompt.Actions.StartPurchase)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local createReducer = Rodux.createReducer
local None = PromptState.None
local v1 = {}

v1[SetPromptState.name] = function(a1, a2) -- Line: 14
    return a2.promptState
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 17; upvalues: PromptState (val)
    return PromptState.None
end

v1[ErrorOccurred.name] = function(a1, a2) -- Line: 20; upvalues: PromptState (val)
    return PromptState.Error
end

v1[StartPurchase.name] = function(a1, a2) -- Line: 23; upvalues: PromptState (val)
    return PromptState.PurchaseInProgress
end

v1[PromptNativeUpsellSuggestions.name] = function(a1, a2) -- Line: 26; upvalues: PromptState (val)
    return PromptState.RobuxUpsell
end

return (createReducer(None, v1))