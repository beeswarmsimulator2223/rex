-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Hooks.usePlaceholderLocalization
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
local React = require(Parent.React)
local u9 = {
    ["IAPExperience.PurchasePrompt.Label.BlackbirdDiscount"] = "Sit amet ({discountPercentage}% elit)",
    ["IAPExperience.PurchasePrompt.Label.BlackbirdDiscountNoPercent"] = "Sit amet",
    ["IAPExperience.PurchasePrompt.Label.GenericDiscount"] = "... ({discountPercentage}% elit)",
    ["IAPExperience.PurchasePrompt.Label.GenericDiscountNoPercent"] = "...",
    ["IAPExperience.PurchasePrompt.Label.BlackbirdSummary"] = "Lorem {robuxIcon} {savingsAmount} ipsum dolor",
    ["IAPExperience.PurchasePrompt.Label.Subtotal"] = "Subtotal",
    ["IAPExperience.PurchasePrompt.Label.SubtotalWithItemCount"] = "Subtotal ({itemCount} items)",
    ["IAPExperience.PurchasePrompt.Label.Total"] = "Total",
}

return function(a1) -- Line: 24; upvalues: React (val), u9 (val); types: a1: table
    return React.useMemo(
        function() -- Line: 25; upvalues: a1 (val), u9 (upval)
            local v1, v2
            local v3 = {}

            for k, v in pairs(a1) do
                v1 = if typeof(v) ~= "table" then v else v[1]
                v2 = u9[v1] or v1

                if typeof(v) == "table" then
                    for k2, i in pairs(v) do
                        if typeof(k2) == "string" then
                            v2 = string.gsub(
                                v2,
                                "{" .. k2 .. "}",
                                function() -- Line: 33; upvalues: i (val)
                                    return (tostring(i))
                                end
                            )
                        end
                    end
                end

                v3[k] = v2
            end

            return v3
        end,
        {a1}
    )
end