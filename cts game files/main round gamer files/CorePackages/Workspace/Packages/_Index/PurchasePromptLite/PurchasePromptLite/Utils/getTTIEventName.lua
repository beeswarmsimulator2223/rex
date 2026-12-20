-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PurchasePromptLite.PurchasePromptLite.Utils.getTTIEventName
-- Decompile time: 0.32 ms

require(script.Parent.Parent.Enums.ProductPurchaseSurface)
return function(a1) -- Line: 6
    return "PurchaseStarted_" .. a1
end