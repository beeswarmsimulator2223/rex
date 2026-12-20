-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Selectors.GetIsFavorite
-- Decompile time: 0.62 ms

local Parent = script.Parent.Parent
local IsDetailsItemPartOfBundleAndOffsale = require(Parent.Selectors.IsDetailsItemPartOfBundleAndOffsale)
local UtilityFunctions = require(Parent.UtilityFunctions)

return function(a1) -- Line: 8; upvalues: IsDetailsItemPartOfBundleAndOffsale (val), UtilityFunctions (val)
    local assetId = a1.detailsInformation.assetId

    if not assetId then
        return false
    end

    local v1 = IsDetailsItemPartOfBundleAndOffsale(a1)

    if v1 == nil then
        return false
    end

    local v2 = a1.assets[assetId]

    if not v2 then
        return false
    end

    if v1 then
        return a1.favorites.bundles[(UtilityFunctions.getBundleId(v2))]
    end

    return a1.favorites.assets[assetId]
end