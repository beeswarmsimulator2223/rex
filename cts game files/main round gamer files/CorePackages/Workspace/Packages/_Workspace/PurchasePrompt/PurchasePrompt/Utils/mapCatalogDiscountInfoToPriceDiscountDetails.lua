-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.mapCatalogDiscountInfoToPriceDiscountDetails
-- Decompile time: 1.27 ms

return function(a1) -- Line: 1
    if type(a1) == "table" and type(a1.discounts) == "table" and #a1.discounts ~= 0 then
        local v1 = {}

        for i, v in ipairs(a1.discounts) do
            table.insert(
                v1,
                {
                    Type = v.discountCampaign or "",
                    AmountInRobux = v.robuxDiscountAmount or 0,
                    Percent = v.robuxDiscountPercentage or 0,
                    LocalizedDiscountAttribution = v.localizedDiscountAttribution,
                }
            )
        end

        return v1
    end

    return nil
end