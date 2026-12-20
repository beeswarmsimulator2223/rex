-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.normalizePriceDiscountDetails
-- Decompile time: 7.13 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local DiscountType = require(Parent.IAPExperience).DiscountType
local FFlagNormalizePriceDiscountAcceptLowercase = require(PurchasePrompt.Flags.FFlagNormalizePriceDiscountAcceptLowercase)
local u14 = {
    [DiscountType.BlackbirdSubscription] = true,
    [DiscountType.RobloxPlusSubscription] = true,
}

local function isValidRawDiscount(a1) -- Line: 14; upvalues: FFlagNormalizePriceDiscountAcceptLowercase (val)
    if type(a1) ~= "table" then
        return false
    end

    if not FFlagNormalizePriceDiscountAcceptLowercase then
        if type(a1.Type) == "string" and a1.Type ~= "" then
            if type(a1.AmountInRobux) ~= "number" or type(a1.Percent) ~= "number" then
                return false
            end

            return true
        end

        return false
    end

    local Type = a1.Type or a1.type
    local AmountInRobux = a1.AmountInRobux or a1.amountInRobux
    local Percent = a1.Percent or a1.percent

    if type(Type) == "string" and Type ~= "" then
        if type(AmountInRobux) ~= "number" or type(Percent) ~= "number" then
            return false
        end

        return true
    end

    return false
end

return function(a1)
    -- Line: 48
    -- upvalues: isValidRawDiscount (val), FFlagNormalizePriceDiscountAcceptLowercase (val), u14 (val)
    -- upvalues: DiscountType (val)
    -- types: a1: table?
    if type(a1) == "table" and #a1 ~= 0 then
        local AmountInRobux, Percent, Type, Type_2, v1
        local v2 = {}

        for i, v in ipairs(a1) do
            if not isValidRawDiscount(v) then
                return {}
            end

            if not FFlagNormalizePriceDiscountAcceptLowercase then
                v1 = {}
                Type_2 = if not u14[v.Type] then DiscountType.Uncategorized else v.Type
                v1.type = Type_2
                v1.amountInRobux = v.AmountInRobux
                v1.percent = v.Percent
                v1.localizedDiscountAttribution = v.LocalizedDiscountAttribution

                table.insert(v2, v1)
            else
                Type = v.Type or v.type
                AmountInRobux = v.AmountInRobux or v.amountInRobux
                Percent = v.Percent or v.percent

                table.insert(
                    v2,
                    {
                        type = if not u14[Type] then DiscountType.Uncategorized else Type,
                        amountInRobux = AmountInRobux,
                        percent = Percent,
                        localizedDiscountAttribution = v.LocalizedDiscountAttribution,
                    }
                )
            end
        end

        return v2
    end

    return {}
end