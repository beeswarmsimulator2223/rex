-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData
-- Decompile time: 7.85 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)

local AvatarExperienceModel = require(AvatarExperienceInspectAndBuy.Parent.AvatarExperienceModel)
local React = require(Parent.React)
local useMemo = React.useMemo
local useCallback = React.useCallback
local RoactUtils = require(Parent.RoactUtils)
local convertAssetInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertAssetInfoToItemData)
local convertBundleInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertBundleInfoToItemData)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local tutils = require(Parent.tutils)
local PerformFetch = require(Parent.Http).PerformFetch
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local FFlagAXEnableBatchItemDetailsFetchV2 = (require(Parent.AvatarExperienceFlags)).FFlagAXEnableBatchItemDetailsFetchV2
local BatchItemDetailsPerformFetchKey = (require(AvatarExperienceInspectAndBuy.Constants)).BatchItemDetailsPerformFetchKey

local function getResellableInsances(a1) -- Line: 28
    return a1.collectibleResellableInstances
end

return function(a1)
    -- Line: 36
    -- upvalues: useCallback (val), ItemTypeEnum (val), FFlagAXEnableBatchItemDetailsFetchV2 (val), PerformFetch (val)
    -- upvalues: BatchItemDetailsPerformFetchKey (val), useSelector (val), tutils (val), getResellableInsances (val)
    -- upvalues: useMemo (val), convertAssetInfoToItemData (val), convertBundleInfoToItemData (val)
    local id = if not a1 then nil else a1.id
    local itemType = if not a1 then nil else a1.itemType
    local v1 = {id, itemType}
    local v2 = useCallback(
        function(a1) -- Line: 40; upvalues: itemType (val), ItemTypeEnum (upval), id (val)
            if itemType == ItemTypeEnum.Asset then
                return a1.assets[id]
            end

            if itemType == ItemTypeEnum.Bundle then
                return a1.bundles[id]
            end

            return nil
        end,
        v1
    )
    local v3 = {id, itemType}
    local v4 = useCallback(
        function(a1)
            -- Line: 49
            -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (upval), PerformFetch (upval)
            -- upvalues: BatchItemDetailsPerformFetchKey (upval), id (val), itemType (val), ItemTypeEnum (upval)
            if FFlagAXEnableBatchItemDetailsFetchV2 then
                return PerformFetch.GetStatus(a1, BatchItemDetailsPerformFetchKey)
            end

            if id and itemType then
                return PerformFetch.GetStatus(a1, (string.format("inspectAndBuy.%d.getItemDetails.%s.%s", a1.storeId, id, if itemType ~= ItemTypeEnum.Asset then tostring(Enum.AvatarItemType.Bundle) else tostring(Enum.AvatarItemType.Asset))))
            end

            return nil
        end,
        v3
    )
    local u25 = useSelector(v2, tutils.deepEqual)
    local u30 = useSelector(getResellableInsances, tutils.deepEqual)
    local v5 = useSelector(v4, tutils.deepEqual)
    local v6 = {u25, u30, itemType}

    return useMemo(
        function()
            -- Line: 74
            -- upvalues: u25 (val), u30 (val), itemType (val), ItemTypeEnum (upval), convertAssetInfoToItemData (upval)
            -- upvalues: convertBundleInfoToItemData (upval)
            local v1 = nil

            if u25 and u25.collectibleItemId ~= nil and u30 ~= nil then
                v1 = u30[u25.collectibleItemId]
            end

            if u25 then
                if itemType == ItemTypeEnum.Asset then
                    return (convertAssetInfoToItemData(u25, v1))
                end

                if itemType == ItemTypeEnum.Bundle then
                    return (convertBundleInfoToItemData(u25, v1))
                end
            end

            return nil
        end,
        v6
    ), v5
end