-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPlayerPrice
-- Decompile time: 1.21 ms

local Parent = script.Parent.Parent
return function(a1, a2, a3) -- Line: 4; types: a1: table, a2: boolean, a3: number?
    if a3 and a3 > 0 then
        return a3
    end

    if not a2 then
        return a1.price
    end

    if a1.premiumPrice ~= nil then
        return a1.premiumPrice
    end

    return a1.price
end