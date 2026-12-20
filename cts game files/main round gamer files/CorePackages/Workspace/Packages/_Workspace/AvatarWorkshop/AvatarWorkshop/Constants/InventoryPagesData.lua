-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Constants.InventoryPagesData
-- Decompile time: 7.64 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local Screens = require(AvatarWorkshop.Navigation.Screens)

require(AvatarWorkshop.Constants.TileShape)

local FocusType = AvatarExperienceModel.Enums.FocusType
local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local v1 = {}
v1[Screens.Inventory.Avatars] = {tileShape = "Tall", showTitles = true, outfitInventoryTypes = {InventoryOutfitType.Avatar}}
v1[Screens.Inventory.Body.FullBody] = {outfitInventoryTypes = {InventoryOutfitType.Body}}
v1[Screens.Inventory.Body.Head] = {outfitInventoryTypes = {InventoryOutfitType.DynamicHead}, focusType = FocusType.Head}
v1[Screens.Inventory.Body.Hair] = {
    focusPadding = 1.7,
    assetTypes = {Enum.AvatarAssetType.HairAccessory},
    focusType = FocusType.Head,
}
v1[Screens.Inventory.Clothing.Top] = {
    assetTypes = {
        Enum.AvatarAssetType.TShirtAccessory,
        Enum.AvatarAssetType.ShirtAccessory,
        Enum.AvatarAssetType.SweaterAccessory,
    },
    focusType = FocusType.Arms,
}
v1[Screens.Inventory.Clothing.Outterwear] = {assetTypes = {Enum.AvatarAssetType.JacketAccessory}, focusType = FocusType.Arms}
v1[Screens.Inventory.Clothing.Bottom] = {
    assetTypes = {
        Enum.AvatarAssetType.PantsAccessory,
        Enum.AvatarAssetType.ShortsAccessory,
        Enum.AvatarAssetType.DressSkirtAccessory,
    },
    focusType = FocusType.Legs,
}
v1[Screens.Inventory.Clothing.Shoes] = {outfitInventoryTypes = {InventoryOutfitType.Shoes}, focusType = FocusType.Legs}
v1[Screens.Inventory.Clothing.ClassicShirt] = {assetTypes = {Enum.AvatarAssetType.Shirt}, focusType = FocusType.Arms}
v1[Screens.Inventory.Clothing.ClassicPants] = {assetTypes = {Enum.AvatarAssetType.Pants}, focusType = FocusType.Legs}
v1[Screens.Inventory.Clothing.ClassicTShirt] = {assetTypes = {Enum.AvatarAssetType.TShirt}, focusType = FocusType.Arms}
v1[Screens.Inventory.Accessories.Hat] = {
    focusPadding = 1.7,
    assetTypes = {Enum.AvatarAssetType.Hat},
    focusType = FocusType.Head,
}
v1[Screens.Inventory.Accessories.Face] = {
    focusPadding = 1.7,
    assetTypes = {Enum.AvatarAssetType.FaceAccessory},
    focusType = FocusType.Face,
}
v1[Screens.Inventory.Accessories.Neck] = {assetTypes = {Enum.AvatarAssetType.NeckAccessory}, focusType = FocusType.Neck}
v1[Screens.Inventory.Accessories.Back] = {
    focusPadding = 1.3,
    assetTypes = {Enum.AvatarAssetType.BackAccessory},
    focusType = FocusType.Arms,
}
v1[Screens.Inventory.Accessories.Waist] = {
    focusPadding = 1.3,
    assetTypes = {Enum.AvatarAssetType.WaistAccessory},
    focusType = FocusType.Waist,
}
v1[Screens.Inventory.Accessories.Shoulder] = {
    assetTypes = {Enum.AvatarAssetType.ShoulderAccessory},
    focusType = FocusType.Shoulders,
}
v1[Screens.Inventory.Accessories.Front] = {assetTypes = {Enum.AvatarAssetType.FrontAccessory}, focusType = FocusType.Arms}
v1[Screens.Inventory.Accessories.Gear] = {assetTypes = {Enum.AvatarAssetType.Gear}, focusType = FocusType.Arms}
v1[Screens.Inventory.Animations.FullSet] = {focusPadding = 0.95, outfitInventoryTypes = {InventoryOutfitType.Animations}}
v1[Screens.Inventory.Animations.Idle] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.IdleAnimation}}
v1[Screens.Inventory.Animations.Walk] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.WalkAnimation}}
v1[Screens.Inventory.Animations.Run] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.RunAnimation}}
v1[Screens.Inventory.Animations.Jump] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.JumpAnimation}}
v1[Screens.Inventory.Animations.Fall] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.FallAnimation}}
v1[Screens.Inventory.Animations.Climb] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.ClimbAnimation}}
v1[Screens.Inventory.Animations.Swim] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.SwimAnimation}}
v1[Screens.Inventory.Emotes] = {focusPadding = 0.95, assetTypes = {Enum.AvatarAssetType.EmoteAnimation}}
v1[Screens.Inventory.Makeup.Looks] = {
    outfitInventoryTypes = {InventoryOutfitType.CreatedMakeup, InventoryOutfitType.PurchasedMakeup},
    focusType = FocusType.Face,
}
v1[Screens.Inventory.Makeup.Eyes] = {assetTypes = {Enum.AvatarAssetType.EyeMakeup}, focusType = FocusType.Face}
v1[Screens.Inventory.Makeup.Lips] = {assetTypes = {Enum.AvatarAssetType.LipMakeup}, focusType = FocusType.Face}
v1[Screens.Inventory.Makeup.Face] = {assetTypes = {Enum.AvatarAssetType.FaceMakeup}, focusType = FocusType.Face}
v1[Screens.Inventory.Makeup.Eyelashes] = {assetTypes = {Enum.AvatarAssetType.EyelashAccessory}, focusType = FocusType.Face}
v1[Screens.Inventory.Makeup.Eyebrows] = {assetTypes = {Enum.AvatarAssetType.EyebrowAccessory}, focusType = FocusType.Face}

return v1