-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Constants
-- Decompile time: 17.12 ms

local v1
local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local LabelAbuseTypeMapping = require(script.Parent.LabelAbuseTypeMapping)

require(script.Parent.Types.CategoryTypes.CategoryTypes)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local OutfitTypes = require(script.Parent.Enums.OutfitTypes)
local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
local v2 = table.freeze({
    height = 1,
    width = 1,
    depth = 1,
    head = 1,
    bodyType = 0,
    proportion = 0,
})
local v3 = {}
local v4 = {}

for i, j in (Enum.AvatarAssetType:GetEnumItems()) do
    v3[j.Name] = (tostring(j.Value))
    v1 = tostring(j.Value)
    v4[v1] = j.Name
end

local v5 = {}
local v6 = tostring(Enum.AssetType.Hat.Value)
v5[v6] = Enum.AccessoryType.Hat
v6 = tostring(Enum.AssetType.HairAccessory.Value)
v5[v6] = Enum.AccessoryType.Hair
v6 = tostring(Enum.AssetType.FaceAccessory.Value)
v5[v6] = Enum.AccessoryType.Face
v6 = tostring(Enum.AssetType.NeckAccessory.Value)
v5[v6] = Enum.AccessoryType.Neck
v6 = tostring(Enum.AssetType.ShoulderAccessory.Value)
v5[v6] = Enum.AccessoryType.Shoulder
v6 = tostring(Enum.AssetType.FrontAccessory.Value)
v5[v6] = Enum.AccessoryType.Front
v6 = tostring(Enum.AssetType.BackAccessory.Value)
v5[v6] = Enum.AccessoryType.Back
v6 = tostring(Enum.AssetType.WaistAccessory.Value)
v5[v6] = Enum.AccessoryType.Waist
v6 = tostring(Enum.AssetType.TShirtAccessory.Value)
v5[v6] = Enum.AccessoryType.TShirt
v6 = tostring(Enum.AssetType.ShirtAccessory.Value)
v5[v6] = Enum.AccessoryType.Shirt
v6 = tostring(Enum.AssetType.PantsAccessory.Value)
v5[v6] = Enum.AccessoryType.Pants
v6 = tostring(Enum.AssetType.JacketAccessory.Value)
v5[v6] = Enum.AccessoryType.Jacket
v6 = tostring(Enum.AssetType.SweaterAccessory.Value)
v5[v6] = Enum.AccessoryType.Sweater
v6 = tostring(Enum.AssetType.ShortsAccessory.Value)
v5[v6] = Enum.AccessoryType.Shorts
v6 = tostring(Enum.AssetType.LeftShoeAccessory.Value)
v5[v6] = Enum.AccessoryType.LeftShoe
v6 = tostring(Enum.AssetType.RightShoeAccessory.Value)
v5[v6] = Enum.AccessoryType.RightShoe
v6 = tostring(Enum.AssetType.DressSkirtAccessory.Value)
v5[v6] = Enum.AccessoryType.DressSkirt
v6 = tostring(Enum.AssetType.EyebrowAccessory.Value)
v5[v6] = Enum.AccessoryType.Eyebrow
v6 = tostring(Enum.AssetType.EyelashAccessory.Value)
v5[v6] = Enum.AccessoryType.Eyelash
v6 = {}

for k, n in v5 do
    v6[n] = k
end

local v7 = {
    [(tostring(Enum.AssetType.TShirt.Value))] = "GraphicTShirt",
    [(tostring(Enum.AssetType.Hat.Value))] = "HatAccessory",
    [(tostring(Enum.AssetType.Shirt.Value))] = "Shirt",
    [(tostring(Enum.AssetType.Pants.Value))] = "Pants",
    [(tostring(Enum.AssetType.Head.Value))] = "Head",
    [(tostring(Enum.AssetType.Face.Value))] = "Face",
    [(tostring(Enum.AssetType.Torso.Value))] = "Torso",
    [(tostring(Enum.AssetType.RightArm.Value))] = "RightArm",
    [(tostring(Enum.AssetType.LeftArm.Value))] = "LeftArm",
    [(tostring(Enum.AssetType.LeftLeg.Value))] = "LeftLeg",
    [(tostring(Enum.AssetType.RightLeg.Value))] = "RightLeg",
    [(tostring(Enum.AssetType.HairAccessory.Value))] = "HairAccessory",
    [(tostring(Enum.AssetType.FaceAccessory.Value))] = "FaceAccessory",
    [(tostring(Enum.AssetType.NeckAccessory.Value))] = "NeckAccessory",
    [(tostring(Enum.AssetType.ShoulderAccessory.Value))] = "ShouldersAccessory",
    [(tostring(Enum.AssetType.FrontAccessory.Value))] = "FrontAccessory",
    [(tostring(Enum.AssetType.BackAccessory.Value))] = "BackAccessory",
    [(tostring(Enum.AssetType.WaistAccessory.Value))] = "WaistAccessory",
    [(tostring(Enum.AssetType.ClimbAnimation.Value))] = "ClimbAnimation",
    [(tostring(Enum.AssetType.FallAnimation.Value))] = "FallAnimation",
    [(tostring(Enum.AssetType.IdleAnimation.Value))] = "IdleAnimation",
    [(tostring(Enum.AssetType.JumpAnimation.Value))] = "JumpAnimation",
    [(tostring(Enum.AssetType.RunAnimation.Value))] = "RunAnimation",
    [(tostring(Enum.AssetType.SwimAnimation.Value))] = "SwimAnimation",
    [(tostring(Enum.AssetType.WalkAnimation.Value))] = "WalkAnimation",
    [(tostring(Enum.AssetType.MoodAnimation.Value))] = "MoodAnimation",
    [(tostring(Enum.AssetType.DynamicHead.Value))] = "Head",
}
local v8 = {
    [v3.EyebrowAccessory] = 0,
    [v3.EyelashAccessory] = 1,
    [v3.Pants] = 2,
    [v3.Shirt] = 3,
    [v3.TShirt] = 4,
    [v3.LeftShoeAccessory] = 5,
    [v3.RightShoeAccessory] = 5,
    [v3.PantsAccessory] = 6,
    [v3.ShortsAccessory] = 7,
    [v3.DressSkirtAccessory] = 8,
    [v3.TShirtAccessory] = 9,
    [v3.ShirtAccessory] = 10,
    [v3.SweaterAccessory] = 11,
    [v3.JacketAccessory] = 12,
    [v3.HairAccessory] = 13,
}
local v9 = {}
local v10 = tostring(Enum.AssetType.TShirtAccessory.Value)
v9[v10] = Enum.AccessoryType.TShirt
v10 = tostring(Enum.AssetType.ShirtAccessory.Value)
v9[v10] = Enum.AccessoryType.Shirt
v10 = tostring(Enum.AssetType.PantsAccessory.Value)
v9[v10] = Enum.AccessoryType.Pants
v10 = tostring(Enum.AssetType.JacketAccessory.Value)
v9[v10] = Enum.AccessoryType.Jacket
v10 = tostring(Enum.AssetType.SweaterAccessory.Value)
v9[v10] = Enum.AccessoryType.Sweater
v10 = tostring(Enum.AssetType.ShortsAccessory.Value)
v9[v10] = Enum.AccessoryType.Shorts
v10 = tostring(Enum.AssetType.LeftShoeAccessory.Value)
v9[v10] = Enum.AccessoryType.LeftShoe
v10 = tostring(Enum.AssetType.RightShoeAccessory.Value)
v9[v10] = Enum.AccessoryType.RightShoe
v10 = tostring(Enum.AssetType.DressSkirtAccessory.Value)
v9[v10] = Enum.AccessoryType.DressSkirt
v10 = tostring(Enum.AssetType.HairAccessory.Value)
v9[v10] = Enum.AccessoryType.Hair
v10 = tostring(Enum.AssetType.EyebrowAccessory.Value)
v9[v10] = Enum.AccessoryType.Eyebrow
v10 = tostring(Enum.AssetType.EyelashAccessory.Value)
v9[v10] = Enum.AccessoryType.Eyelash
v10 = {
    [v3.EyeMakeup] = true,
    [v3.FaceMakeup] = true,
    [v3.LipMakeup] = true,
    [v3.EyebrowAccessory] = true,
    [v3.EyelashAccessory] = true,
}
local v11 = {}
v11[v3.EyeMakeup] = Enum.MakeupType.Eye
v11[v3.FaceMakeup] = Enum.MakeupType.Face
v11[v3.LipMakeup] = Enum.MakeupType.Lip
local v12 = {}
v12[Enum.MakeupType.Eye] = v3.EyeMakeup
v12[Enum.MakeupType.Face] = v3.FaceMakeup
v12[Enum.MakeupType.Lip] = v3.LipMakeup
local v13 = {[v3.FaceMakeup] = 0, [v3.LipMakeup] = 1, [v3.EyeMakeup] = 2}
local v14 = {
    Head = Enum.BodyPart.Head,
    LeftArm = Enum.BodyPart.LeftArm,
    LeftLeg = Enum.BodyPart.LeftLeg,
    RightArm = Enum.BodyPart.RightArm,
    RightLeg = Enum.BodyPart.RightLeg,
    Torso = Enum.BodyPart.Torso,
}
local v15 = {}
v15[InventoryOutfitType.Body] = OutfitTypes.Avatar
v15[InventoryOutfitType.Avatar] = OutfitTypes.Avatar
v15[InventoryOutfitType.DynamicHead] = OutfitTypes.DynamicHead
v15[InventoryOutfitType.Shoes] = OutfitTypes.Shoes
v15[InventoryOutfitType.Animations] = OutfitTypes.Animations
v15[InventoryOutfitType.PurchasedMakeup] = OutfitTypes.Makeup
v15[InventoryOutfitType.CreatedMakeup] = OutfitTypes.Makeup

return {
    BODY_BUNDLE_TYPE_ID = "1",
    SPAWN_EFFECT_ASSET_TYPE_ID_STRING = "97",
    AVATAR_ANIMATIONS_BUNDLE_TYPE_ID = "2",
    SHOES_BUNDLE_TYPE_ID = "3",
    DYNAMIC_HEAD_BUNDLE_TYPE_ID = "4",
    DEFAULT_AVATAR_SCALES = v2,
    BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND = {["1"] = "Body", ["2"] = "AvatarAnimations", ["3"] = "Shoes", ["4"] = "DynamicHead"},
    ASSET_TYPE_TO_ACCESSORY_TYPE = v5,
    ACCESSORY_TYPE_TO_ASSET_TYPE = v6,
    ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP = v7,
    HUMANOID_DESCRIPTION_SCALE_TO_NAME = {
        bodyType = "BodyTypeScale",
        head = "HeadScale",
        height = "HeightScale",
        proportion = "ProportionScale",
        depth = "DepthScale",
        width = "WidthScale",
    },
    BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION = {
        headColor3 = "HeadColor",
        leftArmColor3 = "LeftArmColor",
        leftLegColor3 = "LeftLegColor",
        rightArmColor3 = "RightArmColor",
        rightLegColor3 = "RightLegColor",
        torsoColor3 = "TorsoColor",
    },
    ASSET_TYPE_NAME_TO_ID_STRING = v3,
    ASSET_TYPE_ID_STRING_TO_NAME = v4,
    NAVIGATION_DIRECTION = {IS_LEFT = "IS_LEFT", IS_RIGHT = "IS_RIGHT"},
    LANDSCAPE_UI_WIDTH_PERCENTAGE = 0.6,
    LANDSCAPE_SCENE_WIDTH_PERCENTAGE = 0.4,
    AVATAR_BLOCKY_DEFAULT_BUNDLE_ID = "356",
    AX_TOOLTIP_STORAGE_KEY = "AXTooltipStorageKey",
    AX_TOOLTIP_COUNTERS = {
        Seen = "AXTooltipSeen",
        TimeDismiss = "AXTooltipTimeDismiss",
        ClickDismiss = "AXTooltipClickDismiss",
        CallbackDismiss = "AXTooltipCallbackDismiss",
    },
    AVATAR_EDITOR_CONSTANTS = {
        CreateOutfitKey = "avatar.createOutfit",
        CreateMakeupLookKey = if not FFlagAXCatalogMakeupSupport then nil else "avatar.createMakeupLook",
    },
    LAYERED_CLOTHING_ORDER = v8,
    LAYERED_ASSET_TYPES = v9,
    ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE = v11,
    MAKEUP_TYPE_TO_ASSET_TYPE_ID = v12,
    LAYERED_MAKEUP_ORDER = v13,
    MAKEUP_LOOK_ASSET_TYPES = v10,
    MAX_MAKEUP_LAYERS = 6,
    LOOK_TYPE = {Avatar = "Avatar", Makeup = "Makeup", Outfit = "Outfit", AvatarMoment = "AvatarMoment"},
    MIN_MAKEUP_ITEMS_FOR_LAYERING_BUTTON = 2,
    LabelAbuseTypeMapping = LabelAbuseTypeMapping,
    BODY_PART_NAME_TO_ENUM = v14,
    STATIC_FACIAL_ANIMATION = "StaticFacialAnimation",
    NON_EDITABLE_MAKEUP_GRANT_KEY = "NonEditableMakeup",
    INVENTORY_OUTFIT_TYPE_TO_OUTFIT_TYPE = v15,
    INVENTORY_TYPE_ID_TO_INVENTORY_OUTFIT_TYPE = AvatarExperienceModel.Constants.InventoryTypeIdToInventoryOutfitType,
    INVENTORY_OUTFIT_TYPE_TO_INVENTORY_TYPE_ID = AvatarExperienceModel.Constants.InventoryOutfitTypeToInventoryTypeId,
    IXP_WIDGET_LAYER_EXPOSURE = {AttributeKey = "IXP_LAYER", TagName = "WIDGET"},
}