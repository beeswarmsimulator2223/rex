-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl
-- Decompile time: 2.03 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(AvatarExperienceInspectAndBuy.Types)

local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum

return function(a1) -- Line: 12; upvalues: ItemTypeEnum (val)
    if a1.itemType == ItemTypeEnum.Bundle then
        return "rbxthumb://type=BundleThumbnail&id=" .. a1.id .. "&w=420&h=420"
    end

    if a1.itemType == ItemTypeEnum.Asset then
        return "rbxthumb://type=Asset&id=" .. a1.id .. "&w=420&h=420"
    end

    return nil
end