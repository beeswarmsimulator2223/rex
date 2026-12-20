-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPlayerProductInfoPrice
-- Decompile time: 3.26 ms

local Parent = script.Parent.Parent
return function(a1, a2) -- Line: 5
    if not a2 then
        return a1.PriceInRobux or 0
    end

    if a1.PremiumPriceInRobux ~= nil then
        return a1.PremiumPriceInRobux
    end

    return a1.PriceInRobux or 0
end