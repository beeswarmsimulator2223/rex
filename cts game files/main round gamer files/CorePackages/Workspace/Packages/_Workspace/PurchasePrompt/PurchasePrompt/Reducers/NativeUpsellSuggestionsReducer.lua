-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.NativeUpsellSuggestionsReducer
-- Decompile time: 1.10 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PromptNativeUpsellSuggestions.name] = function(a1, a2) -- Line: 9
    return {
        products = a2.products,
        selection = a2.selection,
        virtualItemBadgeType = a2.virtualItemBadgeType,
        experimentVariant = a2.experimentVariant,
    }
end

return createReducer(
    {},
    v1
)