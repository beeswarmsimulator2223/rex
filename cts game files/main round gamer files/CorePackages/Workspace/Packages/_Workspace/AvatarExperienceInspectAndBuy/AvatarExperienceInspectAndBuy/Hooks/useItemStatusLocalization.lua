-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useItemStatusLocalization
-- Decompile time: 4.63 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(AvatarExperienceInspectAndBuy.Types)

local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local Constants = require(AvatarExperienceInspectAndBuy.Constants)
local AssetLocalizationKeys = Constants.AssetLocalizationKeys
local BundleLocalizationKeys = Constants.BundleLocalizationKeys
local PriceStatusLocalizationKeys = Constants.PriceStatusLocalizationKeys
local ItemDetailsLocalizationKeys = Constants.ItemDetailsLocalizationKeys
local Cryo = require(Parent.Cryo)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return function(a1)
    -- Line: 17
    -- upvalues: React (val), ItemTypeEnum (val), BundleLocalizationKeys (val), AssetLocalizationKeys (val), Cryo (val)
    -- upvalues: PriceStatusLocalizationKeys (val), ItemDetailsLocalizationKeys (val), useLocalization (val)
    local v1 = {a1}
    local u6 = React.useMemo(
        function()
            -- Line: 18
            -- upvalues: a1 (val), ItemTypeEnum (upval), BundleLocalizationKeys (upval), AssetLocalizationKeys (upval)
            if a1 and a1.itemType == ItemTypeEnum.Bundle then
                return BundleLocalizationKeys
            end

            return AssetLocalizationKeys
        end,
        v1
    )

    return (useLocalization(
        (React.useMemo(
            function()
                -- Line: 22
                -- upvalues: Cryo (upval), u6 (val), PriceStatusLocalizationKeys (upval)
                -- upvalues: ItemDetailsLocalizationKeys (upval), a1 (val)
                local join = Cryo.Dictionary.join
                local v1 = PriceStatusLocalizationKeys
                local v2 = ItemDetailsLocalizationKeys
                local v3 = {}
                local v4 = {ItemDetailsLocalizationKeys.ownedItems}
                v4.QUANTITY = if not a1 then
                    0
                else
                    if not a1.collectibleItemDetails then
                        0
                    else
                        a1.collectibleItemDetails.resellableCount
                v3.ownedItems = v4

                return join(u6, v1, v2, v3)
            end,
            {u6, a1}
        ))
    ))
end