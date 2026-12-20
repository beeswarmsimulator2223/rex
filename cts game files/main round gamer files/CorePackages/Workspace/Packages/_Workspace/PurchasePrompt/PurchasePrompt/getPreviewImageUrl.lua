-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.getPreviewImageUrl
-- Decompile time: 3.74 ms

local Parent = script.Parent
local ContentProvider = game:GetService("ContentProvider")
local ItemType = require(Parent.Enums.ItemType)
local v1 = string.gsub(ContentProvider.BaseUrl:lower(), "https?://m.", "https?://www.")
local u21 = v1 .. "thumbs/asset.ashx?assetid="
local u24 = v1 .. "outfit-thumbnail/image?userOutfitId=%s&width=100&height=100&format=png"

return function(a1, a2) -- Line: 14; upvalues: ItemType (val), u24 (val), u21 (val)
    if a1.itemType == ItemType.Bundle then
        if a1.costumeId then
            return string.format(u24, a1.costumeId)
        end

        return u21 .. (tostring(a1.items[1].id)) .. "&x=100&y=100&format=png"
    end

    if a1.AssetId ~= nil and a1.AssetId ~= 0 then
        return u21 .. (tostring(a1.AssetId)) .. "&x=100&y=100&format=png"
    end

    if a1.IconImageAssetId ~= nil then
        return u21 .. (tostring(a1.IconImageAssetId)) .. "&x=100&y=100&format=png"
    end

    if a1.ImageUrl ~= nil then
        return a1.ImageUrl
    end

    if a2 == Enum.Platform.XBoxOne then
        return "rbxasset://textures/ui/Shell/Icons/ROBUXIcon@1080.png"
    end

    return u21 .. (tostring(nil)) .. "&x=100&y=100&format=png"
end