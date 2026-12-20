-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.AssetsCarousel.MarketplaceAssetTile
-- Decompile time: 4.50 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local CatalogItemCard = require(Parent.AvatarExperienceCommon).Components.CatalogItemCard.CatalogItemCard
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Enums = require(ProfilePlatform.Common.Enums)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagProfilePlatformFixResaleLimitedPrice = require(ProfilePlatform.Flags.FFlagProfilePlatformFixResaleLimitedPrice)

return function(a1)
    -- Line: 46
    -- upvalues: useLocalization (val), TextKeys (val), Enums (val), Constants (val)
    -- upvalues: FFlagProfilePlatformFixResaleLimitedPrice (val), React (val), CatalogItemCard (val)
    -- upvalues: ItemCardThumbnail (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- types: a1: table
    local v1 = useLocalization({free = TextKeys.CatalogLabelFree, offSale = TextKeys.CatalogLabelOffSale})
    local BundleThumbnail = if a1.itemType ~= Enums.ItemTypes.Bundle then
        Constants.RbxthumbTypes.Asset
    else
        Constants.RbxthumbTypes.BundleThumbnail
    local v2 = nil

    if not a1.isOffSale then
        if a1.price == 0 then
            v2 = {type = Enums.PriceLineContentType.Text, text = v1.free}
        elseif a1.price then
            v2 = {type = Enums.PriceLineContentType.Price, price = a1.price}
        end
    else
        v2 = if not FFlagProfilePlatformFixResaleLimitedPrice
            or not a1.lowestResalePrice or not (0 < a1.lowestResalePrice) then
            {type = Enums.PriceLineContentType.Text, text = v1.offSale}
        else
            {type = Enums.PriceLineContentType.Price, price = a1.lowestResalePrice}
    end

    return React.createElement(
        CatalogItemCard,
        {
            Selectable = true,
            title = a1.name,
            presentationSlot = React.createElement(
                ItemCardThumbnail,
                {url = getRbxthumbWithTypeSizeAndOptions(a1.assetId, BundleThumbnail, 150)}
            ),
            onActivated = a1.onActivated,
            priceLineContent = v2,
            Size = UDim2.fromScale(1, 1),
        }
    )
end