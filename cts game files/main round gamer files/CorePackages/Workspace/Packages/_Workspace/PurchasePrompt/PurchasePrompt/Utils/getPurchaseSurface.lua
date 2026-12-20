-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPurchaseSurface
-- Decompile time: 2.64 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local AppContext = require(PurchasePrompt.Utils.AppContext)
local ProductPurchaseSurface = (require(Parent.PurchasePromptLite)).Enums.ProductPurchaseSurface

return function(a1) -- Line: 6; upvalues: AppContext (val), ProductPurchaseSurface (val)
    if a1 and a1.surface then
        return a1.surface
    end

    if AppContext.get() == AppContext.Enum.IN_EXPERIENCE then
        return ProductPurchaseSurface.InExperience
    end

    return ProductPurchaseSurface.Unknown
end