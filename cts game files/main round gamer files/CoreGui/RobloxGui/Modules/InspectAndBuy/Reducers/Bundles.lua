-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Bundles
-- Decompile time: 5.06 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local SetBundles = require(Parent.Actions.SetBundles)
local SetFavoriteBundle = require(Parent.Actions.SetFavoriteBundle)
local UpdateBulkPuchaseResults = require(Parent.Actions.UpdateBulkPuchaseResults)
local SetAvatarPreviewDetails = require(Parent.Actions.SetAvatarPreviewDetails)
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local FFlagAXEnableFetchAvatarPreview = require(Parent.Flags.FFlagAXEnableFetchAvatarPreview)
local FFlagAXEnableInspectAndBuyBulkPurchase = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagAXEnableInspectAndBuyBulkPurchase
local BundleInfo = require(Parent.Models.BundleInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetFavoriteBundle.name] = function(a1, a2) -- Line: 32; upvalues: Cryo (val), BundleInfo (val)
    local v1 = Cryo.Dictionary.join(
        {},
        a1[a2.id] or {}
    )
    a1[a2.id] = (Cryo.Dictionary.join(v1, BundleInfo.fromGetFavoriteForAsset(a2.id, a2.isFavorite)))

    return a1
end

local name_2 = UpdateBulkPuchaseResults.name
v1[name_2] = if not FFlagAXEnableInspectAndBuyBulkPurchase then
    nil
else
    function(a1, a2) -- Line: 43; upvalues: Cryo (val), BundleInfo (val)
        local v1

        for i, j in a2.result.Items do
            if j.type == Enum.MarketplaceProductType.AvatarBundle then
                v1 = Cryo.Dictionary.join(
                    {},
                    a1[j.id]
                )
                a1[j.id] = (Cryo.Dictionary.join(v1, BundleInfo.fromBulkPurchaseResult(j, v1)))
            end
        end

        return a1
    end
local name_3 = SetAvatarPreviewDetails.name
v1[name_3] = if not FFlagAXEnableFetchAvatarPreview then
    nil
else
    function(a1, a2) -- Line: 59; upvalues: ItemTypeEnum (val), BundleInfo (val), Cryo (val)
        local look = a2.avatarPreviewDetails.look
        local v1 = {}

        if look.items then
            local v2

            for i, j in look.items do
                if j.itemType == ItemTypeEnum.Bundle then
                    v2 = tostring(j.id)
                    v1[v2] = (BundleInfo.fromAvatarPreviewItem(j))
                end
            end
        end

        return Cryo.Dictionary.join(a1, v1)
    end

v1[SetBundles.name] = function(a1, a2) -- Line: 76; upvalues: Cryo (val), BundleInfo (val)
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = a1

    for i, v in ipairs(a2.bundles) do
        assert(v.bundleId ~= nil, "Expected a bundle id when setting a bundle's information.")

        v3 = v6[v.bundleId] or {}

        if v.assetsInBundle then
            v4 = {}
            v1 = nil
            v2 = nil

            for i2, j in v.assetsInBundle, v1, v2 do
                for k, n in v3.assetsInBundle or {} do
                    if n.id == j.id then
                        table.insert(v4, (Cryo.Dictionary.join(n, j)))
                        break
                    end
                end
            end

            v.assetsInBundle = v4
        end

        v5[v.bundleId] = (Cryo.Dictionary.join(v3, v))

        if v5[v.bundleId] then
            v5[v.bundleId] = (BundleInfo.getSaleDetailsForCollectibles(v5[v.bundleId]))
        end
    end

    return Cryo.Dictionary.join(v6, v5)
end

return createReducer(
    {},
    v1
)