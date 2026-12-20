-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.aliasSortAndFiltersToLegacyKeys
-- Decompile time: 1.17 ms

local u0 = {
    sort = "sortEnumValue",
    filterSalesType = "filterSalesTypeEnumValue",
    filterCreators = "filterCreatorsTypeEnumValue",
    filterPrice = "filterPriceEnumValue",
    filterUnavailableItems = "filterUnavailableItemsEnumValue",
}
return function(a1) -- Line: 21; upvalues: u0 (val)
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    local v2 = table.clone(a1)

    for i, j in u0 do
        v1 = a1[i]

        if v1 ~= nil then
            v2[j] = v1
        end
    end

    return v2
end