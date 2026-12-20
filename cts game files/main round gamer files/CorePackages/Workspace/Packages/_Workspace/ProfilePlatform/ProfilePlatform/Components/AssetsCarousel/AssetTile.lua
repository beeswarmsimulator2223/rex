-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.AssetsCarousel.AssetTile
-- Decompile time: 2.67 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local PriceFooter = require(script.Parent.PriceFooter)
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local UIBlox = require(Parent.UIBlox)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagProfilePlatformFixResaleLimitedPrice = require(ProfilePlatform.Flags.FFlagProfilePlatformFixResaleLimitedPrice)
local ItemTile = UIBlox.Tile.ItemTile

return function(a1)
    -- Line: 34
    -- upvalues: Enums (val), Constants (val), getRbxthumbWithTypeSizeAndOptions (val), React (val), ItemTile (val)
    -- upvalues: PriceFooter (val), FFlagProfilePlatformFixResaleLimitedPrice (val)
    -- types: a1: table
    return React.createElement(
        ItemTile,
        {
            useMaxTitleHeight = false,
            titleTextLineCount = 1,
            Selectable = true,
            name = a1.name,
            thumbnail = getRbxthumbWithTypeSizeAndOptions(a1.assetId, if not a1.itemType then Constants.RbxthumbTypes.Asset else if a1.itemType ~= Enums.ItemTypes.Bundle then Constants.RbxthumbTypes.Asset else Constants.RbxthumbTypes.BundleThumbnail, 150),
            onActivated = a1.onActivated,
            footer = React.createElement(
                PriceFooter,
                {
                    price = a1.price,
                    isOffSale = a1.isOffSale,
                    lowestResalePrice = if not FFlagProfilePlatformFixResaleLimitedPrice then nil else a1.lowestResalePrice,
                }
            ),
        }
    )
end