-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.EconomicRestrictionErrorReducer
-- Decompile time: 1.10 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetEconomicRestrictionError = require(PurchasePrompt.Actions.SetEconomicRestrictionError)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetEconomicRestrictionError.name] = function(a1, a2) -- Line: 10
    return {timeoutMinutes = a2.timeoutMinutes, violationType = a2.violationType}
end

return createReducer(
    {},
    v1
)