-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.shouldCheckSubscriptionMembershipForProductType
-- Decompile time: 0.92 ms

local u5 = game:DefineFastString("PriceChangedSubscriptionMembershipCheckProductTypes", "")
return function(a1) -- Line: 9; upvalues: u5 (val); types: a1: string?
    if a1 ~= nil and u5 ~= "" then
        local v1

        for i in string.gmatch(u5, "[^,]+") do
            v1 = (i:gsub("^%s+", "")):gsub("%s+$", "")

            if v1 ~= "" and v1 == a1 then
                return true
            end
        end

        return false
    end

    return false
end