-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectVIPServerOfferType
-- Decompile time: 0.72 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local selectProductPrice = require(script.Parent.selectProductPrice)

require(PurchasePrompt.types)

return function(a1) -- Line: 19; upvalues: selectProductPrice (val); types: a1: table
    if a1.productInfo.isFreeWithRobloxPlus then
        return "plus_included"
    end

    if selectProductPrice(a1) == 0 then
        return "free"
    end

    return "paid"
end