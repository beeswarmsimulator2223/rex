-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.ABVariationReducer
-- Decompile time: 1.52 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Rodux = PurchasePromptDeps.Rodux
local Cryo = PurchasePromptDeps.Cryo
local SetABVariation = require(PurchasePrompt.Actions.SetABVariation)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetABVariation.name] = function(a1, a2) -- Line: 10; upvalues: Cryo (val)
    assert(type(a2.key) == "string", "Expected 'key' to be a string")
    assert(type(a2.variation) == "string", "Expected 'variation' to be a string")

    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.key] = a2.variation

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))