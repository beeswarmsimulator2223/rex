-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Constants.InventorySlotsData
-- Decompile time: 5.93 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local Screens = require(AvatarWorkshop.Navigation.Screens)
local IconName = Foundation.Enums.IconName
local Inventory = Screens.Inventory
local v1 = {}
v1[Inventory.Body.FullBody] = {showsBody = true, placeholderIcon = IconName.PersonStanding}
v1[Inventory.Body.Head] = {
    placeholderIcon = IconName.HeadBlank,
    equippedAssetTypes = {Enum.AvatarAssetType.DynamicHead},
}
v1[Inventory.Body.Hair] = {placeholderIcon = IconName.HeadFemale}
v1[Inventory.Body.Skin] = {showsSkinColors = true, placeholderIcon = IconName.PaintBucket}
v1[Inventory.Clothing.Top] = {placeholderIcon = IconName.Tshirt}
v1[Inventory.Clothing.Outterwear] = {placeholderIcon = IconName.Jacket}
v1[Inventory.Clothing.Bottom] = {placeholderIcon = IconName.Pants}
v1[Inventory.Clothing.Shoes] = {
    placeholderIcon = IconName.Shoe,
    equippedAssetTypes = {Enum.AvatarAssetType.RightShoeAccessory},
}
v1[Inventory.Clothing.ClassicShirt] = {placeholderIcon = IconName.Shirt_2dText}
v1[Inventory.Clothing.ClassicPants] = {placeholderIcon = IconName.Pants_2dText}
v1[Inventory.Clothing.ClassicTShirt] = {placeholderIcon = IconName.Tshirt_2dText}
v1[Inventory.Accessories.Hat] = {placeholderIcon = IconName.HatFedora}
v1[Inventory.Accessories.Face] = {placeholderIcon = IconName.Glasses}
v1[Inventory.Accessories.Neck] = {placeholderIcon = IconName.Necklace}
v1[Inventory.Accessories.Back] = {placeholderIcon = IconName.ButterflyWings}
v1[Inventory.Accessories.Waist] = {placeholderIcon = IconName.Belt}
v1[Inventory.Accessories.Shoulder] = {placeholderIcon = IconName.Parrot}
v1[Inventory.Accessories.Front] = {placeholderIcon = IconName.Purse}
v1[Inventory.Accessories.Gear] = {placeholderIcon = IconName.Sword}
v1[Inventory.Animations.FullSet] = {
    placeholderIcon = IconName.DotFramePersonStanding,
    equippedAssetTypes = {Enum.AvatarAssetType.IdleAnimation},
}
v1[Inventory.Animations.Idle] = {placeholderIcon = IconName.PersonStanding}
v1[Inventory.Animations.Walk] = {placeholderIcon = IconName.PersonWalking}
v1[Inventory.Animations.Run] = {placeholderIcon = IconName.PersonRunning}
v1[Inventory.Animations.Jump] = {placeholderIcon = IconName.PersonJumping}
v1[Inventory.Animations.Fall] = {placeholderIcon = IconName.PersonFalling}
v1[Inventory.Animations.Climb] = {placeholderIcon = IconName.PersonClimbing}
v1[Inventory.Animations.Swim] = {placeholderIcon = IconName.PersonSwimming}
v1[Inventory.Makeup.Looks] = {placeholderIcon = IconName.TwoMakeupBrushes}
v1[Inventory.Makeup.Eyes] = {placeholderIcon = IconName.EyeWithEyeliner}
v1[Inventory.Makeup.Lips] = {placeholderIcon = IconName.Lips}
v1[Inventory.Makeup.Face] = {placeholderIcon = IconName.HeadBlush}
v1[Inventory.Makeup.Eyelashes] = {placeholderIcon = IconName.Eyelashes}
v1[Inventory.Makeup.Eyebrows] = {placeholderIcon = IconName.Eyebrows}

return v1