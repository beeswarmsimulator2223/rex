-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Constants
-- Decompile time: 2.99 ms

local v1
local AvatarExperienceModel = script:FindFirstAncestor("AvatarExperienceModel")
local Parent = AvatarExperienceModel.Parent

require(AvatarExperienceModel.Types.CommonTypes)

local InventoryOutfitType = require(AvatarExperienceModel.Enums.InventoryOutfitType)
local FFlagAXInventoryDurablesSupport = require(Parent.AvatarExperienceFlags).FFlagAXInventoryDurablesSupport
local v2 = {}
local v3 = {}
local EnumItems = Enum.BundleType:GetEnumItems()
local v4 = EnumItems

for i, j in v4 do
    v2[j.Name] = (tostring(j.Value))
    v1 = tostring(j.Value)
    v3[v1] = j.Name
end

if FFlagAXInventoryDurablesSupport then
    v4 = tostring(#EnumItems + 1)
    v2.Avatars = v4
    v3[v4] = "Avatars"
end

v4 = game:DefineFastInt("AXMakeupZoomRadius", 7)
local v5 = game:DefineFastInt("AXMakeupLooksZoomRadius", 7)
local v6 = game:DefineFastInt("AXEyelashesZoomRadius", 7)
local v7 = game:DefineFastInt("AXEyebrowsZoomRadius", 7)
local v8 = game:DefineFastInt("AXFaceMakeupZoomRadius", 7)
v1 = game:DefineFastInt("AXLipMakeupZoomRadius", 7)
local v9 = game:DefineFastInt("AXEyeMakeupZoomRadius", 7)
local v10 = game:DefineFastInt("AXPhotoboothMomentsZoomRadius", 17)
local v11 = {
    ["1"] = InventoryOutfitType.Body,
    ["2"] = InventoryOutfitType.DynamicHead,
    ["3"] = InventoryOutfitType.Avatar,
    ["4"] = InventoryOutfitType.Shoes,
    ["5"] = InventoryOutfitType.Animations,
    ["6"] = InventoryOutfitType.PurchasedMakeup,
    ["7"] = InventoryOutfitType.CreatedMakeup,
}
local v12 = {}

for k, n in v11 do
    v12[n] = (tonumber(k))
end

return {
    AnimationCategoryCameraZoomRadius = 5,
    BundleTypeIdStrings = v2,
    BundleTypeIdStringToName = v3,
    CameraZoomRadius = {
        BodyCategories = {Heads = 8.5, Hair = 8.5, ClassicHeads = 6.5, ClassicFaces = 7},
        DynamicBodyCategories = {
            Style = 6.5,
            Hair = 8.5,
            ClassicHeads = 6.5,
            ClassicFaces = 7,
            Torsos = 9,
            Arms = 13,
            Legs = 13.5,
        },
        CatalogAccessories = {
            Hats = 11,
            Face = 4.5,
            Neck = 9,
            Shoulder = 11,
            Front = 9.5,
            Back = 21,
            Waist = 17,
        },
        AvatarEditorAccessories = {
            Hats = 11,
            Face = 7,
            Neck = 9,
            Shoulder = 11,
            Front = 9.5,
            Back = 21,
            Waist = 17,
        },
        AccessoryAdjustment = {
            Hat = 11,
            Face = 7,
            Neck = 9,
            Shoulder = 11,
            Front = 21,
            Back = 21,
            Waist = 17,
        },
        Clothing = {
            Shirts = 12,
            TShirts = 12,
            Sweaters = 12,
            Jackets = 12,
            Pants = 12,
            Shorts = 12,
            Shoes = 12,
            ClassicShirts = 12,
            ClassicTShirts = 12,
            ClassicPants = 12,
            Tops = 12,
            Outerwear = 12,
            Bottoms = 12,
            Bodysuits = 12,
        },
        Makeup = {
            Makeup = v4,
            MakeupLooks = v5,
            Eyelashes = v6,
            Eyebrows = v7,
            FaceMakeup = v8,
            LipMakeup = v1,
            EyeMakeup = v9,
        },
        Special = {HeadRefinement = 7, PhotoboothMoments = v10},
    },
    InventoryOutfitTypeToInventoryTypeId = v12,
    InventoryTypeIdToInventoryOutfitType = v11,
}