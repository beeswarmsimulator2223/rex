-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Assets
-- Decompile time: 5.16 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local AssetInfo = require(Parent.Models.AssetInfo)
local SetAssets = require(Parent.Actions.SetAssets)
local SetBundlesAssetIsPartOf = require(Parent.Actions.SetBundlesAssetIsPartOf)
local SetAssetFromBundleInfo = require(Parent.Actions.SetAssetFromBundleInfo)
local SetAvatarPreviewDetails = require(Parent.Actions.SetAvatarPreviewDetails)
local SetFavoriteAsset = require(Parent.Actions.SetFavoriteAsset)
local UpdateBulkPuchaseResults = require(Parent.Actions.UpdateBulkPuchaseResults)
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local FFlagAXEnableFetchAvatarPreview = require(Parent.Flags.FFlagAXEnableFetchAvatarPreview)
local FFlagAXEnableInspectAndBuyBulkPurchase = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagAXEnableInspectAndBuyBulkPurchase
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetFavoriteAsset.name] = function(a1, a2) -- Line: 23; upvalues: Cryo (val), AssetInfo (val)
    local v1 = Cryo.Dictionary.join(
        {},
        a1[a2.id] or {}
    )
    a1[a2.id] = (Cryo.Dictionary.join(v1, AssetInfo.fromGetFavoriteForAsset(a2.id, a2.isFavorite)))

    return a1
end

local name_2 = UpdateBulkPuchaseResults.name
v1[name_2] = if not FFlagAXEnableInspectAndBuyBulkPurchase then
    nil
else
    function(a1, a2) -- Line: 34; upvalues: Cryo (val), AssetInfo (val)
        local v1

        for i, j in a2.result.Items do
            if j.type == Enum.MarketplaceProductType.AvatarAsset then
                v1 = Cryo.Dictionary.join(
                    {},
                    a1[j.id]
                )
                a1[j.id] = (Cryo.Dictionary.join(v1, AssetInfo.fromBulkPurchaseResult(j, v1)))
            end
        end

        return a1
    end

v1[SetAssets.name] = function(a1, a2) -- Line: 49; upvalues: Cryo (val), AssetInfo (val)
    local v1
    local v2 = {}
    local v3 = a1

    for i, v in ipairs(a2.assets) do
        assert(v.assetId ~= nil, "Expected an asset id when setting an asset's information.")

        v1 = v3[v.assetId] or {}
        v2[v.assetId] = (Cryo.Dictionary.join(v1, v))

        if v2[v.assetId] then
            v2[v.assetId] = (AssetInfo.getSaleDetailsForCollectibles(v2[v.assetId]))
        end
    end

    return (Cryo.Dictionary.join(v3, v2))
end

local name_4 = SetAvatarPreviewDetails.name
v1[name_4] = if not FFlagAXEnableFetchAvatarPreview then
    nil
else
    function(a1, a2) -- Line: 70; upvalues: ItemTypeEnum (val), AssetInfo (val), Cryo (val)
        local v1
        local look = a2.avatarPreviewDetails.look

        if not look.items then
            return a1
        end

        local v2 = {}

        for i, j in look.items do
            if j.itemType == ItemTypeEnum.Asset then
                v1 = tostring(j.id)
                v2[v1] = (AssetInfo.fromAvatarPreviewItem(j))
            end
        end

        return Cryo.Dictionary.join(a1, v2)
    end

v1[SetBundlesAssetIsPartOf.name] = function(a1, a2) -- Line: 91; upvalues: AssetInfo (val), Cryo (val)
    local v1 = tostring(a2.assetId)
    return Cryo.Dictionary.join(
        a1,
        {
            [v1] = Cryo.Dictionary.join(
                a1[v1] or {},
                (AssetInfo.fromGetAssetBundles(v1, a2.bundleIds))
            ),
        }
    )
end

v1[SetAssetFromBundleInfo.name] = function(a1, a2) -- Line: 100; upvalues: AssetInfo (val), Cryo (val)
    local bundleInfo = a2.bundleInfo
    local v1 = tostring(a2.assetId)

    return Cryo.Dictionary.join(
        a1,
        {
            [v1] = Cryo.Dictionary.join(
                a1[v1] or {},
                (AssetInfo.fromBundleInfo(v1, bundleInfo))
            ),
        }
    )
end

return createReducer(
    {},
    v1
)