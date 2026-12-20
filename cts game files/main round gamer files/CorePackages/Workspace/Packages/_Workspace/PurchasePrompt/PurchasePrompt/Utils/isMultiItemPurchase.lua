-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isMultiItemPurchase
-- Decompile time: 1.22 ms

local Parent_2 = script.Parent.Parent
local RequestType = require(Parent_2.Enums.RequestType)

function isMultiItemPurchase(a1) -- Line: 4; upvalues: RequestType (val)
    return a1 == RequestType.Look
end

return isMultiItemPurchase