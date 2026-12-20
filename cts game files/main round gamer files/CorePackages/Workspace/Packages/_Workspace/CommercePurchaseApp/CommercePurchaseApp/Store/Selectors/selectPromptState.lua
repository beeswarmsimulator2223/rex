-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Selectors.selectPromptState
-- Decompile time: 0.69 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
require(CommercePurchaseApp.Store.Types)
require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)

return function(a1) -- Line: 8
    return a1.commercePurchaseState.promptState
end