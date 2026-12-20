-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Models.RobuxUpsell
-- Decompile time: 1.43 ms

local Parent = script.Parent.Parent
return {
    new = function(a1, a2, a3, a4, a5) -- Line: 23; types: a1: number, a2: string, a3: string, a4: number, a5: string?
        return {
            id = a1,
            providerId = a2,
            productName = a3,
            robuxAmount = a4,
            price = a5,
        }
    end,
    fromJson = function(a1) -- Line: 39; types: a1: table
        return {
            id = a1.roblox_product_id,
            providerId = a1.provider_product_id,
            productName = a1.roblox_product_name,
            robuxAmount = a1.robux_amount,
            robuxAmountBeforeBonus = a1.robux_amount_before_bonus,
            price = a1.price,
        }
    end,
}