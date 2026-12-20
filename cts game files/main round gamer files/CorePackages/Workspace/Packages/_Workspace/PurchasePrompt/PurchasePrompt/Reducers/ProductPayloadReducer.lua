-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.ProductPayloadReducer
-- Decompile time: 2.13 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetProductPayload = require(PurchasePrompt.Actions.SetProductPayload)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagPromptPurchaseClearStateOnCompletion = require(PurchasePrompt.Flags.FFlagPromptPurchaseClearStateOnCompletion)
local u26 = {}
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetProductPayload.name] = function(a1, a2) -- Line: 15
    return a2.productPayload
end

v1[CompleteRequest.name] = function(a1, a2)
    -- Line: 18
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), u26 (val)
    -- upvalues: FFlagPromptPurchaseClearStateOnCompletion (val)
    if FFlagEnableUnifiedPurchaseFlowForDevSubs and a1.kind == "DeveloperSubscription" then
        return u26
    end

    if FFlagPromptPurchaseClearStateOnCompletion then
        return u26
    end

    return a1
end

return (createReducer(u26, v1))