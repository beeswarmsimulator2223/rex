-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getTryOnBackgroundImage
-- Decompile time: 1.44 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommon = require(Parent.AXCommon)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(AvatarExperienceInspectAndBuy.Types)

local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local AvatarBackground = AXCommon.Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground

return function(a1) -- Line: 13; upvalues: ItemTypeEnum (val), AvatarBackground (val), getItemThumbnailUrl (val)
    if a1 ~= nil
        and a1.itemType == ItemTypeEnum.Asset
        and a1.itemSubType == AvatarBackground then
        return getItemThumbnailUrl({itemType = a1.itemType, id = a1.itemId})
    end

    return nil
end