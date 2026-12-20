-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getExperienceProductInfoUtil
-- Decompile time: 0.75 ms

return {
    fromProduct = function(a1) -- Line: 11
        return {
            universeId = a1.universeId,
            isForSale = a1.isForSale,
            productId = a1.productId,
            price = a1.price,
            sellerId = a1.sellerId,
        }
    end,
}