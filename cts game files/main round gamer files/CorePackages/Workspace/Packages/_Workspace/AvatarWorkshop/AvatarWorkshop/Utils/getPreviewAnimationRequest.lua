-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getPreviewAnimationRequest
-- Decompile time: 2.68 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(AvatarWorkshop.Constants.InventoryPagesData)
require(AvatarWorkshop.Stores.Creators.createUiStateStore)

local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local u20 = {
    [Enum.AvatarAssetType.IdleAnimation] = "idle",
    [Enum.AvatarAssetType.WalkAnimation] = "walk",
    [Enum.AvatarAssetType.RunAnimation] = "run",
    [Enum.AvatarAssetType.JumpAnimation] = "jump",
    [Enum.AvatarAssetType.FallAnimation] = "fall",
    [Enum.AvatarAssetType.ClimbAnimation] = "climb",
    [Enum.AvatarAssetType.SwimAnimation] = "swim",
}

return function(a1, a2) -- Line: 28; upvalues: InventoryOutfitType (val), u20 (val); types: a2: number?
    local v1
    local outfitInventoryTypes = a1.outfitInventoryTypes

    if outfitInventoryTypes and table.find(outfitInventoryTypes, InventoryOutfitType.Animations) then
        return {kind = "Pack", animation = "all"}
    end

    if (if not a1.assetTypes then nil else a1.assetTypes[1])
        == Enum.AvatarAssetType.EmoteAnimation then
        if a2 then
            return {kind = "Emote", assetId = a2}
        end

        return nil
    end

    local v2 = if not v1 then nil else u20[v1]

    if v2 then
        return {kind = "Pack", animation = v2}
    end

    return nil
end