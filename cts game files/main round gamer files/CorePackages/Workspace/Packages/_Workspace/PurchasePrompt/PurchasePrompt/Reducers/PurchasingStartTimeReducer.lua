-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchasingStartTimeReducer
-- Decompile time: 1.04 ms

local Parent_2 = script.Parent.Parent
local StartPurchase = require(Parent_2.Actions.StartPurchase)

return function(a1, a2) -- Line: 5; upvalues: StartPurchase (val)
    if a2.type == StartPurchase.name then
        return a2.purchasingStartTime
    end

    return a1 or -1
end