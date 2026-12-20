-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Utils.buildGiftItem
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceGifting")).Parent
local ItemType = require(Parent.Gifting).Enums.ItemType

return function(a1) -- Line: 9; upvalues: ItemType (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return {itemType = ItemType.CollectibleItem, itemId = a1}
    end

    return nil
end