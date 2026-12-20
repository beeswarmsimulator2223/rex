-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Enums.CatalogCategories
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("AvatarExperienceModel").Parent
local enumerate = require(Parent.enumerate)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)

return enumerate(
    script.Name,
    {
        Featured = "Featured",
        Recommended = "Recommended",
        Characters = "Characters",
        Avatars = "Avatars",
        Clothing = "Clothing",
        Accessories = "Accessories",
        Head = "Head",
        Body = "Body",
        Makeup = "Makeup",
        AllAnimations = "AllAnimations",
        Emotes = "Emotes",
        Backgrounds = if not AvatarExperienceFlags.FFlagAXCatalogBackgroundsSupport then nil else "Backgrounds",
        Props = if not AvatarExperienceFlags.FFlagAXCatalogM41Props then nil else "Props",
        HighDefinition = if not AvatarExperienceFlags.FFlagAXAddHDCatalogTab then nil else "HighDefinition",
    }
)