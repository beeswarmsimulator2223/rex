-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Logger.GreenlistedEndpointsForLogging
-- Decompile time: 2.07 ms

local u0 = {
    ["catalog/sponsored-items"] = "avatar_experience_sponsored_items",
    ["marketplace-widgets/v1/widgets?requestId"] = "avatar_experience_marketplace_widgets",
    ["v3/outfits"] = "avatar_experience_outfits",
    ["catalog/items/details"] = "avatar_experience_item_details",
    ["recommendations/user-inventory"] = "avatar_experience_recommended_user_inventory",
    ["v1/purchases/products"] = "avatar_experience_purchase_product",
    ["autocomplete-avatar/v2/suggest"] = "avatar_experience_auto_complete",
    ["topic/get-topics"] = "avatar_experience_get_topics",
    ["widgets/search"] = "avatar_experience_widget_search",
    ["widgets/hydrate"] = "avatar_experience_widget_hydrate",
    ["marketplace-widgets/v1/pills"] = "avatar_experience_catalog_categories",
}
local u12 = {}

function u12.isSuccessStatusCode(a1, a2) -- Line: 25; types: a1: table, a2: number
    local v1 = false

    if a2 >= 200 then
        v1 = a2 < 300
    end

    return v1
end

function u12.getMatchingName(a1, a2) -- Line: 32; upvalues: u12 (val), u0 (val); types: a1: string, a2: number
    local v1 = tostring(a2)
    local v2 = if not u12:isSuccessStatusCode(a2) then "api_error_" else "api_success_"

    for i, j in u0 do
        if string.find(a1, i, 1, true) then
            return v2 .. j .. "_" .. v1
        end
    end

    return nil
end

function u12.sendStatusCodeCounter(a1, a2, a3)
    -- Line: 49
    -- upvalues: u12 (val)
    -- types: a1: string, a2: number, a3: userdata?
    if not a3 then
        a3 = game:GetService("RbxAnalyticsService")
    end

    local v1 = u12.getMatchingName(a1, a2)

    if v1 and a3 then
        a3:ReportCounter(v1, 1)
    end
end

return u12