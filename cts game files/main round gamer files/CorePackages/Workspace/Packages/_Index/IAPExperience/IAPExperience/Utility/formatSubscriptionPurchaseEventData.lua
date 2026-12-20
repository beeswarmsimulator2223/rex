-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.formatSubscriptionPurchaseEventData
-- Decompile time: 0.53 ms

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 1
    -- types: a1: string, a2: string, a3: string, a4: string?, a5: string, a6: string, a7: string, a8: string
    -- types: a9: string, a10: number, a11: string
    local v1 = nil
    local v2 = nil

    for i, j in string.gmatch(a6, "(%w+)-(%w+)") do
        v2 = string.upper(i)
        v1 = j
    end

    return {
        purchase_flow_uuid = a1,
        purchase_flow_event_type = a2,
        view_name = a3,
        input_type = a4,
        subscription_provider_id = a5,
        subscription_product_type_prefix = v2,
        subscription_id = v1,
        localized_subscription_name = a7,
        localized_subscription_description = a8,
        subscription_period = a9,
        price_in_cents_usd = a10,
        display_price = a11,
    }
end