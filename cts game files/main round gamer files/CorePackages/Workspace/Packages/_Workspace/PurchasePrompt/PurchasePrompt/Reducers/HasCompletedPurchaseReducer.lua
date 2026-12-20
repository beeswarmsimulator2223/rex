-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.HasCompletedPurchaseReducer
-- Decompile time: 1.77 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local PurchaseCompleteRecieved = require(PurchasePrompt.Actions.PurchaseCompleteRecieved)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PurchaseCompleteRecieved.name] = function(a1, a2) -- Line: 10
    return true
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 13
    return false
end

return createReducer(false, v1)