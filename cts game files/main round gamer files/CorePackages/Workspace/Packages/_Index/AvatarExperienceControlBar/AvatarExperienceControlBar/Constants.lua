-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Constants
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceControlBar")).Parent
local FFlagAXResetAvatarButton = require(Parent.AvatarExperienceFlags).FFlagAXResetAvatarButton
local v1 = if not FFlagAXResetAvatarButton then
    nil
else
    {
        Enum.AssetType.Head,
        Enum.AssetType.Face,
        Enum.AssetType.Torso,
        Enum.AssetType.RightArm,
        Enum.AssetType.LeftArm,
        Enum.AssetType.LeftLeg,
        Enum.AssetType.RightLeg,
        Enum.AssetType.HairAccessory,
        Enum.AssetType.ClimbAnimation,
        Enum.AssetType.FallAnimation,
        Enum.AssetType.IdleAnimation,
        Enum.AssetType.JumpAnimation,
        Enum.AssetType.RunAnimation,
        Enum.AssetType.SwimAnimation,
        Enum.AssetType.WalkAnimation,
        Enum.AssetType.EmoteAnimation,
        Enum.AssetType.EyebrowAccessory,
        Enum.AssetType.EyelashAccessory,
        Enum.AssetType.MoodAnimation,
        Enum.AssetType.DynamicHead,
    }
local v2 = {}

if FFlagAXResetAvatarButton then
    for i, j in v1 do
        table.insert(v2, (tostring(j.Value)))
    end
end

return {AssetTypesToKeep = v1, AssetTypeStringsToKeep = v2}