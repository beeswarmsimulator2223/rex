-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Enums.CatalogSubcategories
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local enumerate = require(Parent.enumerate)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)

return enumerate(
    script.Name,
    {
        Featured = "Featured",
        Limited = "Limited",
        Community = "Community",
        Premium = "Premium",
        Shirts = "Shirts",
        TShirts = "TShirts",
        Sweaters = "Sweaters",
        Jackets = "Jackets",
        Pants = "Pants",
        DressesAndSkirts = "DressSkirt",
        Shorts = "Shorts",
        Shoes = "Shoes",
        ClassicShirts = "Classic Shirts",
        ClassicTShirts = "Classic T-Shirts",
        ClassicPants = "Classic Pants",
        Bodysuits = "Bodysuits",
        Hats = "Hats",
        Face = "Face",
        FullMasks = if not AvatarExperienceFlags.FFlagAXCatalogM41FullMasks then nil else "Full Masks",
        Neck = "Neck",
        Shoulder = "Shoulder",
        HandAndArm = if not AvatarExperienceFlags.FFlagAXCatalogM41HandAndArm then
            nil
        else
            if not AvatarExperienceFlags.FFlagAXFixHandAndArmWidgetApiContext then
                "Hand & Arm"
            else
                "Hand And Arm",
        Front = "Front",
        Back = "Back",
        Waist = "Waist",
        Gear = "Gear",
        FullBodies = "Full Bodies",
        Heads = "Heads",
        Hair = "Hair",
        MakeupLooks = "Makeup Looks",
        EyeMakeup = "Eye Makeup",
        FaceMakeup = "Face Makeup",
        LipMakeup = "Lip Makeup",
        Eyelashes = "Eyelashes",
        Eyebrows = "Eyebrows",
        AnimationBundles = "AnimationBundles",
        Emotes = "Emotes",
        Props = if not AvatarExperienceFlags.FFlagAXCatalogM41Props then nil else "Props",
    }
)