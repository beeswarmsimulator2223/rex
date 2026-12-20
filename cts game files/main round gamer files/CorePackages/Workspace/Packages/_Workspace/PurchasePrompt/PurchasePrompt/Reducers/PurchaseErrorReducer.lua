-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseErrorReducer
-- Decompile time: 1.32 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ErrorOccurred.name] = function(a1, a2) -- Line: 12
    return a2.purchaseError
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 15
    return {}
end

return createReducer(
    {},
    v1
)