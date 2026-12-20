-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Selectors.GetPurchaseAnalyticsOptions
-- Decompile time: 1.50 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.Services.Analytics)
require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

return function(a1, a2, a3, a4) -- Line: 18; upvalues: Constants (val); types: a2: string?, a3: string?, a4: number?
    local bundleType, v1

    if not a2 then
        return {price = a4}
    end

    if a3 == Constants.ItemType.Bundle then
        local bundles = a1.bundles and a1.bundles[a2]

        if not bundles then
            return {price = a4}
        end

        bundleType = bundles.bundleType
        v1 = tonumber(bundles.price)

        return {
            itemSubType = if bundleType == nil then nil else if bundleType == "" then nil else bundleType,
            price = a4 or v1,
        }
    end

    local assets = a1.assets and a1.assets[a2]

    if not assets then
        return {price = a4}
    end

    bundleType = assets.assetTypeId
    v1 = tonumber(assets.price)

    return {
        itemSubType = if bundleType == nil then nil else if bundleType == "" then nil else bundleType,
        price = a4 or v1,
    }
end