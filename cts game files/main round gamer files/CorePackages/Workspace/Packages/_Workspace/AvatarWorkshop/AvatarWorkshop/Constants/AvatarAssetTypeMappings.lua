-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Constants.AvatarAssetTypeMappings
-- Decompile time: 2.20 ms

local v1 = {}
v1[Enum.AvatarAssetType.Hat] = Enum.AccessoryType.Hat
v1[Enum.AvatarAssetType.HairAccessory] = Enum.AccessoryType.Hair
v1[Enum.AvatarAssetType.FaceAccessory] = Enum.AccessoryType.Face
v1[Enum.AvatarAssetType.NeckAccessory] = Enum.AccessoryType.Neck
v1[Enum.AvatarAssetType.ShoulderAccessory] = Enum.AccessoryType.Shoulder
v1[Enum.AvatarAssetType.FrontAccessory] = Enum.AccessoryType.Front
v1[Enum.AvatarAssetType.BackAccessory] = Enum.AccessoryType.Back
v1[Enum.AvatarAssetType.WaistAccessory] = Enum.AccessoryType.Waist
v1[Enum.AvatarAssetType.TShirtAccessory] = Enum.AccessoryType.TShirt
v1[Enum.AvatarAssetType.ShirtAccessory] = Enum.AccessoryType.Shirt
v1[Enum.AvatarAssetType.PantsAccessory] = Enum.AccessoryType.Pants
v1[Enum.AvatarAssetType.JacketAccessory] = Enum.AccessoryType.Jacket
v1[Enum.AvatarAssetType.SweaterAccessory] = Enum.AccessoryType.Sweater
v1[Enum.AvatarAssetType.ShortsAccessory] = Enum.AccessoryType.Shorts
v1[Enum.AvatarAssetType.LeftShoeAccessory] = Enum.AccessoryType.LeftShoe
v1[Enum.AvatarAssetType.RightShoeAccessory] = Enum.AccessoryType.RightShoe
v1[Enum.AvatarAssetType.DressSkirtAccessory] = Enum.AccessoryType.DressSkirt
v1[Enum.AvatarAssetType.EyebrowAccessory] = Enum.AccessoryType.Eyebrow
v1[Enum.AvatarAssetType.EyelashAccessory] = Enum.AccessoryType.Eyelash
local v2 = {
    [Enum.AvatarAssetType.EyebrowAccessory] = 0,
    [Enum.AvatarAssetType.EyelashAccessory] = 1,
    [Enum.AvatarAssetType.LeftShoeAccessory] = 5,
    [Enum.AvatarAssetType.RightShoeAccessory] = 5,
    [Enum.AvatarAssetType.PantsAccessory] = 6,
    [Enum.AvatarAssetType.ShortsAccessory] = 7,
    [Enum.AvatarAssetType.DressSkirtAccessory] = 8,
    [Enum.AvatarAssetType.TShirtAccessory] = 9,
    [Enum.AvatarAssetType.ShirtAccessory] = 10,
    [Enum.AvatarAssetType.SweaterAccessory] = 11,
    [Enum.AvatarAssetType.JacketAccessory] = 12,
    [Enum.AvatarAssetType.HairAccessory] = 13,
}
local v3 = {}
v3[Enum.AvatarAssetType.FaceMakeup] = Enum.MakeupType.Face
v3[Enum.AvatarAssetType.LipMakeup] = Enum.MakeupType.Lip
v3[Enum.AvatarAssetType.EyeMakeup] = Enum.MakeupType.Eye
local v4 = {
    [Enum.AvatarAssetType.FaceMakeup] = 0,
    [Enum.AvatarAssetType.LipMakeup] = 1,
    [Enum.AvatarAssetType.EyeMakeup] = 2,
}
local v5 = Enum.AvatarAssetType:FromValue(97)
local v6 = {}

for i, j in Enum.AvatarAssetType:GetEnumItems() do
    v6[j.Value] = j
end

return {
    assetTypeToAccessoryType = v1,
    layeredClothingOrder = v2,
    assetTypeToMakeupType = v3,
    layeredMakeupOrder = v4,
    spawnEffectAssetType = v5,
    assetTypeFromId = v6,
}