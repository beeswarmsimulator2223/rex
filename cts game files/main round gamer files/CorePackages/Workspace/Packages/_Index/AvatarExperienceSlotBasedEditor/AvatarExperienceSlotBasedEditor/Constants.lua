-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Constants
-- Decompile time: 12.84 ms

require(script.Parent.Types)

local InventoryFilters = require(script.Parent.Enums.InventoryFilters)
local SlotType = require(script.Parent.Enums.SlotType)
local v1 = {}
local Categories = require(script.Parent.Enums.Categories)
local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local AvatarEditorSubcategories = require(Parent.AvatarExperienceModel).Enums.AvatarEditorSubcategories
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagRemoveClassicHeadsAndFaces = AvatarExperienceFlags.FFlagRemoveClassicHeadsAndFaces
local FFlagAXMigrateBuilderIcons = AvatarExperienceFlags.FFlagAXMigrateBuilderIcons
local FFlagAXSlotsDesktopRedesign = AvatarExperienceFlags.FFlagAXSlotsDesktopRedesign
local FFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local FFlagAXCustomizeBackgrounds = AvatarExperienceFlags.FFlagAXCustomizeBackgrounds
local FFlagAXDownrankMakeupCustomize = AvatarExperienceFlags.FFlagAXDownrankMakeupCustomize
local FFlagAXSpawnEffects = AvatarExperienceFlags.FFlagAXSpawnEffects
local FFlagAXSpawnEffectsNewIcon = AvatarExperienceFlags.FFlagAXSpawnEffectsNewIcon
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local IconName = require(Parent.Foundation).Enums.IconName
local IconVariant = require(Parent.Foundation).Enums.IconVariant
local v2 = {
    FullBody = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/body_on"
    else
        {name = IconName.PersonStanding, variant = IconVariant.Filled},
    ClassicHead = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/classicHead_on"
    else
        {name = IconName.HeadBlank, variant = IconVariant.Filled},
    Hair = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/hair_on"
    else
        {name = IconName.HeadFemale, variant = IconVariant.Filled},
    Faces = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/faces_on"
    else
        {name = IconName.FaceWinking, variant = IconVariant.Filled},
    Clothing = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/clothing_on"
    else
        {name = IconName.ClothesHanger, variant = IconVariant.Filled},
    Jackets = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/jackets_on"
    else
        {name = IconName.Jacket, variant = IconVariant.Filled},
    Shirts = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/shirts_on"
    else
        {name = IconName.Shirt, variant = IconVariant.Filled},
    Pants = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/pants_on"
    else
        {name = IconName.Pants, variant = IconVariant.Filled},
    Shoes = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/shoes_on"
    else
        {name = IconName.Shoe, variant = IconVariant.Filled},
    ClassicTShirts = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/classicTshirts_on"
    else
        {name = IconName.Tshirt_2dText, variant = IconVariant.Filled},
    ClassicShirts = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/classicShirts_on"
    else
        {name = IconName.Shirt_2dText, variant = IconVariant.Filled},
    ClassicPants = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/classicPants_on"
    else
        {name = IconName.Pants_2dText, variant = IconVariant.Filled},
    Accessories = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/accessories_off"
    else
        {name = IconName.BowTie, variant = IconVariant.Filled},
    Head = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/hats_on"
    else
        {name = IconName.HatFedora, variant = IconVariant.Filled},
    Face = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/eyes_on"
    else
        {name = IconName.Glasses, variant = IconVariant.Filled},
    Neck = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/neck_off"
    else
        {name = IconName.Necklace, variant = IconVariant.Filled},
    Shoulder = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/shoulder_on"
    else
        {name = IconName.Parrot, variant = IconVariant.Filled},
    Front = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/front_on"
    else
        {name = IconName.Purse, variant = IconVariant.Filled},
    Back = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/back_on"
    else
        {name = IconName.ButterflyWings, variant = IconVariant.Filled},
    Waist = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/waist_on"
    else
        {name = IconName.Belt, variant = IconVariant.Filled},
    Gear = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/gear_on"
    else
        {name = IconName.Sword, variant = IconVariant.Filled},
    Animation = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/animation_off"
    else
        {name = IconName.PersonTeleport, variant = IconVariant.Filled},
    Idle = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/idle_on"
    else
        {name = IconName.PersonStanding, variant = IconVariant.Filled},
    Walk = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/walk_off"
    else
        {name = IconName.PersonWalking, variant = IconVariant.Filled},
    Jump = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/jump_off"
    else
        {name = IconName.PersonJumping, variant = IconVariant.Filled},
    Fall = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/fall_off"
    else
        {name = IconName.PersonFalling, variant = IconVariant.Filled},
    Climb = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/climb_off"
    else
        {name = IconName.PersonClimbing, variant = IconVariant.Filled},
    Swim = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/swim_off"
    else
        {name = IconName.PersonSwimming, variant = IconVariant.Filled},
    Emote = if not FFlagAXMigrateBuilderIcons then
        "icons/controls/emoteOn"
    else
        {name = IconName.SquareFaceWavingHand, variant = IconVariant.Filled},
    Reset = if not FFlagAXMigrateBuilderIcons then
        "icons/actions/reset"
    else
        {name = IconName.ArrowSpinClockwise, variant = IconVariant.Regular},
    Undo = if not FFlagAXMigrateBuilderIcons then
        "icons/actions/edit/undo"
    else
        {name = IconName.ArrowCurlToLeft, variant = IconVariant.Regular},
    Redo = if not FFlagAXMigrateBuilderIcons then
        "icons/actions/edit/redo"
    else
        {name = IconName.ArrowCurlToRight, variant = IconVariant.Regular},
    Torso = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/torsos_on"
    else
        {name = IconName.Torso, variant = IconVariant.Filled},
    Arm = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/arms_on"
    else
        {name = IconName.Arm, variant = IconVariant.Filled},
    Leg = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/legs_on"
    else
        {name = IconName.Leg, variant = IconVariant.Filled},
    Inventory = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/inventoryOff"
    else
        {name = IconName.Backpack, variant = IconVariant.Regular},
    Adjust = if not FFlagAXMigrateBuilderIcons then
        "icons/actions/adjust"
    else
        {name = IconName.ThreeSlidersHorizontal, variant = IconVariant.Regular},
    Success = if not FFlagAXMigrateBuilderIcons then
        "icons/status/success_small"
    else
        {name = IconName.CheckLarge, variant = IconVariant.Filled},
    Add = if not FFlagAXMigrateBuilderIcons then
        "icons/actions/edit/add"
    else
        {name = IconName.CirclePlus, variant = IconVariant.Regular},
    Build = if not FFlagAXMigrateBuilderIcons then
        "icons/menu/clothing/build_on"
    else
        {name = IconName.PersonStandingDualArrowsVertical, variant = IconVariant.Filled},
    Eyelashes = if not FFlagAXMigrateBuilderIcons then
        IconName.Eyelashes
    else
        {name = IconName.Eyelashes, variant = IconVariant.Regular},
    Eyebrows = if not FFlagAXMigrateBuilderIcons then
        IconName.Eyebrows
    else
        {name = IconName.Eyebrows, variant = IconVariant.Regular},
    Backgrounds = {name = IconName.Image, variant = IconVariant.Filled},
}
local v3 = {}
local PersonStandingInEllipse = if not FFlagAXSpawnEffectsNewIcon then
    IconName.SquareDashedPersonStanding
else
    IconName.PersonStandingInEllipse
v3.name = PersonStandingInEllipse
v3.variant = IconVariant.Filled
v2.SpawnEffects = v3
v3 = {
    Enum.AssetType.LeftLeg,
    Enum.AssetType.RightLeg,
    Enum.AssetType.LeftArm,
    Enum.AssetType.RightArm,
    Enum.AssetType.Torso,
    Enum.AssetType.Head,
    Enum.AssetType.DynamicHead,
}
local v4 = {Categories.All, Categories.Avatars, Categories.Body}

if not FFlagAXDownrankMakeupCustomize then
    table.insert(v4, Categories.Makeup)
end

table.insert(v4, Categories.Clothing)
table.insert(v4, Categories.Accessories)

if FFlagAXCustomizeBackgrounds then
    table.insert(v4, Categories.Backgrounds)
end

table.insert(v4, Categories.Animations)
table.insert(v4, Categories.Emotes)

if FFlagAXDownrankMakeupCustomize then
    table.insert(v4, Categories.Makeup)
end

local v5 = {}

for i, j in v4 do
    v5[j] = i - 1
end

local v6 = {}
local All = Categories.All
v6[All] = {
    name = "All",
    hide = true,
    nameTranslationKey = if not FFlagAXSlotsDesktopRedesign then "Feature.Catalog.Label.Avatars" else "Feature.Avatar.Heading.All",
    index = v5[Categories.All],
    slots = {},
    disableScrollAway = if not FFlagAXEnableInventorySearch then nil else true,
}
v6[Categories.Avatars] = {
    name = "Avatars",
    nameTranslationKey = "Feature.Catalog.Label.Avatars",
    index = v5[Categories.Avatars],
    slots = {},
}
local Body = Categories.Body
v6[Body] = {
    name = "Body",
    nameTranslationKey = "Feature.Catalog.Label.Body",
    index = v5[Categories.Body],
    slots = if FFlagRemoveClassicHeadsAndFaces then
        {
            {
                name = "Body",
                nameTranslationKey = "Feature.Catalog.Label.FullBody",
                editorSubcategory = AvatarEditorSubcategories.PurchasedCharacters,
                assetTypes = {},
            },
            {
                nameTranslationKey = "Feature.Avatar.Label.Hair",
                icon = v2.Hair,
                editorSubcategory = AvatarEditorSubcategories.Hair,
                assetTypes = {Enum.AvatarAssetType.HairAccessory},
            },
            {
                nameTranslationKey = "Feature.Avatar.Label.Head",
                icon = v2.ClassicHead,
                editorSubcategory = AvatarEditorSubcategories.Heads,
                assetTypes = {Enum.AvatarAssetType.DynamicHead},
            },
            {
                name = "Build",
                nameTranslationKey = "Feature.Avatar.Label.Build",
                assetTypes = {},
                icon = v2.Build,
                editorSubcategory = AvatarEditorSubcategories.Build,
            },
            {
                name = "Skin",
                nameTranslationKey = "Feature.Avatar.Label.Skin",
                editorSubcategory = AvatarEditorSubcategories.Skin,
                assetTypes = {},
            },
        }
    else
        {
            {
                name = "Body",
                nameTranslationKey = "Feature.Catalog.Label.FullBody",
                editorSubcategory = AvatarEditorSubcategories.PurchasedCharacters,
                assetTypes = {},
            },
            {
                nameTranslationKey = "Feature.Avatar.Label.Hair",
                icon = v2.Hair,
                editorSubcategory = AvatarEditorSubcategories.Hair,
                assetTypes = {Enum.AvatarAssetType.HairAccessory},
            },
            {
                nameTranslationKey = "Feature.Avatar.Label.Head",
                icon = v2.ClassicHead,
                editorSubcategory = AvatarEditorSubcategories.Heads,
                assetTypes = {Enum.AvatarAssetType.DynamicHead, Enum.AvatarAssetType.Head},
            },
            {
                name = "Classic Face",
                nameTranslationKey = "Feature.Avatar.Label.Face",
                icon = v2.Faces,
                editorSubcategory = AvatarEditorSubcategories.ClassicFaces,
                assetTypes = {Enum.AvatarAssetType.Face},
            },
            {
                name = "Build",
                nameTranslationKey = "Feature.Avatar.Label.Build",
                assetTypes = {},
                icon = v2.Build,
                editorSubcategory = AvatarEditorSubcategories.Build,
            },
            {
                name = "Skin",
                nameTranslationKey = "Feature.Avatar.Label.Skin",
                editorSubcategory = AvatarEditorSubcategories.Skin,
                assetTypes = {},
            },
        },
}
v6[Categories.Makeup] = {
    name = "Makeup",
    nameTranslationKey = "Feature.Avatar.Label.Makeup",
    resetSlotOnClearAll = true,
    index = v5[Categories.Makeup],
    slots = {
        {
            nameTranslationKey = "Feature.Avatar.Label.Eyelashes",
            hide = true,
            icon = v2.Eyelashes,
            editorSubcategory = AvatarEditorSubcategories.MakeupLooks,
            eligibleSubcategories = {
                AvatarEditorSubcategories.MakeupLooks,
                AvatarEditorSubcategories.EyeMakeup,
                AvatarEditorSubcategories.FaceMakeup,
                AvatarEditorSubcategories.LipMakeup,
            },
            assetTypes = {},
        },
        {
            layerLimit = 6,
            name = "Makeup",
            nameTranslationKey = "Feature.Avatar.Label.MakeupLayer",
            deselectable = true,
            slotType = SlotType.LayeredSlot,
            eligibleSubcategories = {
                AvatarEditorSubcategories.EyeMakeup,
                AvatarEditorSubcategories.FaceMakeup,
                AvatarEditorSubcategories.LipMakeup,
            },
            editorSubcategory = AvatarEditorSubcategories.EyeMakeup,
            assetTypes = {
                Enum.AvatarAssetType.EyeMakeup,
                Enum.AvatarAssetType.FaceMakeup,
                Enum.AvatarAssetType.LipMakeup,
            },
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Eyelashes",
            deselectable = true,
            icon = v2.Eyelashes,
            editorSubcategory = AvatarEditorSubcategories.Eyelashes,
            assetTypes = {Enum.AvatarAssetType.EyelashAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Eyebrows",
            deselectable = true,
            icon = v2.Eyebrows,
            editorSubcategory = AvatarEditorSubcategories.Eyebrows,
            assetTypes = {Enum.AvatarAssetType.EyebrowAccessory},
        },
    },
}
v6[Categories.Clothing] = {
    name = "Clothing",
    nameTranslationKey = "Feature.Catalog.Label.Clothing",
    index = v5[Categories.Clothing],
    slots = {
        {
            nameTranslationKey = "Feature.Avatar.Label.Top",
            icon = v2.Shirts,
            editorSubcategory = AvatarEditorSubcategories.Tops,
            assetTypes = {
                Enum.AvatarAssetType.ShirtAccessory,
                Enum.AvatarAssetType.TShirtAccessory,
                Enum.AvatarAssetType.SweaterAccessory,
            },
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Outerwear",
            icon = v2.Jackets,
            editorSubcategory = AvatarEditorSubcategories.Outerwear,
            assetTypes = {Enum.AvatarAssetType.JacketAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Bottom",
            icon = v2.Pants,
            editorSubcategory = AvatarEditorSubcategories.Bottoms,
            assetTypes = {
                Enum.AvatarAssetType.PantsAccessory,
                Enum.AvatarAssetType.ShortsAccessory,
                Enum.AvatarAssetType.DressSkirtAccessory,
            },
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Shoes",
            icon = v2.Shoes,
            editorSubcategory = AvatarEditorSubcategories.Shoes,
            assetTypes = {Enum.AvatarAssetType.RightShoeAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.ShirtClassic",
            icon = v2.ClassicShirts,
            editorSubcategory = AvatarEditorSubcategories.ClassicShirts,
            assetTypes = {Enum.AvatarAssetType.Shirt},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.PantsClassic",
            icon = v2.ClassicPants,
            editorSubcategory = AvatarEditorSubcategories.ClassicPants,
            assetTypes = {Enum.AvatarAssetType.Pants},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.TShirtClassic",
            icon = v2.ClassicTShirts,
            editorSubcategory = AvatarEditorSubcategories.ClassicTShirts,
            assetTypes = {Enum.AvatarAssetType.TShirt},
        },
    },
}
local Accessories_2 = Categories.Accessories
local v7 = {
    name = "Accessories",
    nameTranslationKey = "Feature.Catalog.LabelAccessories",
    index = v5[Categories.Accessories],
    slots = {
        {
            name = "Head",
            nameTranslationKey = "Feature.Avatar.Label.Head",
            icon = v2.Head,
            editorSubcategory = AvatarEditorSubcategories.Hats,
            assetTypes = {Enum.AvatarAssetType.Hat},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Face",
            icon = v2.Face,
            editorSubcategory = AvatarEditorSubcategories.Face,
            assetTypes = {Enum.AvatarAssetType.FaceAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Neck",
            icon = v2.Neck,
            editorSubcategory = AvatarEditorSubcategories.Neck,
            assetTypes = {Enum.AvatarAssetType.NeckAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Back",
            icon = v2.Back,
            editorSubcategory = AvatarEditorSubcategories.Back,
            assetTypes = {Enum.AvatarAssetType.BackAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Waist",
            icon = v2.Waist,
            editorSubcategory = AvatarEditorSubcategories.Waist,
            assetTypes = {Enum.AvatarAssetType.WaistAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Shoulder",
            icon = v2.Shoulder,
            editorSubcategory = AvatarEditorSubcategories.Shoulder,
            assetTypes = {Enum.AvatarAssetType.ShoulderAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Front",
            icon = v2.Front,
            editorSubcategory = AvatarEditorSubcategories.Front,
            assetTypes = {Enum.AvatarAssetType.FrontAccessory},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Gear",
            icon = v2.Gear,
            editorSubcategory = AvatarEditorSubcategories.Gear,
            assetTypes = {Enum.AvatarAssetType.Gear},
        },
    },
}
v6[Accessories_2] = v7
local Backgrounds_2 = Categories.Backgrounds

if FFlagAXCustomizeBackgrounds then
    v7 = {
        name = "Backgrounds",
        nameTranslationKey = "Feature.Catalog.Label.Backgrounds",
        index = v5[Categories.Backgrounds],
    }
    v7.slots = {}
else
    v7 = nil
end

v6[Backgrounds_2] = v7
v6[Categories.Animations] = {
    name = "Animations",
    nameTranslationKey = "Feature.Avatar.Heading.Animations",
    index = v5[Categories.Animations],
    slots = {
        {
            nameTranslationKey = "Feature.Avatar.Label.AnimationFullSet",
            icon = v2.Animation,
            editorSubcategory = AvatarEditorSubcategories.AnimationFullSets,
            assetTypes = {Enum.AvatarAssetType.IdleAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Idle",
            icon = v2.Idle,
            editorSubcategory = AvatarEditorSubcategories.IdleAnimations,
            assetTypes = {Enum.AvatarAssetType.IdleAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Walk",
            icon = v2.Walk,
            editorSubcategory = AvatarEditorSubcategories.WalkAnimations,
            assetTypes = {Enum.AvatarAssetType.WalkAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Run",
            icon = v2.Animation,
            editorSubcategory = AvatarEditorSubcategories.RunAnimations,
            assetTypes = {Enum.AvatarAssetType.RunAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Jump",
            icon = v2.Jump,
            editorSubcategory = AvatarEditorSubcategories.JumpAnimations,
            assetTypes = {Enum.AvatarAssetType.JumpAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Fall",
            icon = v2.Fall,
            editorSubcategory = AvatarEditorSubcategories.FallAnimations,
            assetTypes = {Enum.AvatarAssetType.FallAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Climb",
            icon = v2.Climb,
            editorSubcategory = AvatarEditorSubcategories.ClimbAnimations,
            assetTypes = {Enum.AvatarAssetType.ClimbAnimation},
        },
        {
            nameTranslationKey = "Feature.Avatar.Label.Swim",
            icon = v2.Swim,
            editorSubcategory = AvatarEditorSubcategories.SwimAnimations,
            assetTypes = {Enum.AvatarAssetType.SwimAnimation},
        },
    },
}
v6[Categories.Emotes] = {
    name = "Emotes",
    nameTranslationKey = "Feature.Catalog.Label.Emotes",
    index = v5[Categories.Emotes],
    slots = {},
}

if FFlagAXSpawnEffects then
    table.insert(
        v6[Categories.Animations].slots,
        1,
        {
            nameTranslationKey = "Feature.Avatar.Label.Spawn",
            icon = v2.SpawnEffects,
            editorSubcategory = AvatarEditorSubcategories.SpawnEffects,
            assetTypes = {(Enum.AvatarAssetType:FromValue(97))},
        }
    )
end

local v8 = if not FFlagAXInventoryDurablesExpiredFilter then nil else {[InventoryFilters.Expired] = 2}
v1.Categories = Categories
v1.SlotEditorCategories = v6
v1.Icons = v2
v1.BodyAssetTypes = v3
v1.InventoryFilterToAvailabilityStatus = v8
v1.ActionBarHeight = 64

return v1