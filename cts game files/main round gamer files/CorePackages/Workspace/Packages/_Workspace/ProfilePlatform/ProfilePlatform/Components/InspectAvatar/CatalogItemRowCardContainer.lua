-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.CatalogItemRowCardContainer
-- Decompile time: 5.82 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local CatalogRowItemCard = require(Parent.AvatarExperienceCommon).Components.CatalogItemCard.CatalogRowItemCard
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local getPriceLineContent = require(Parent.AvatarExperienceInspectAndBuy).Utils.getPriceLineContent
local View = Foundation.View
local Checkbox = Foundation.Checkbox
local useTokens = Foundation.Hooks.useTokens
local InputSize = Foundation.Enums.InputSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagProfileInspectAvatarBuyAll = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBuyAll)

require(ProfilePlatform.Common.Types)

local ItemDisplayHelpers = require(script.Parent.ItemDisplayHelpers)

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), ItemDisplayHelpers (val), useLocalization (val), React (val), View (val)
    -- upvalues: FFlagProfileInspectAvatarBuyAll (val), Checkbox (val), InputSize (val), CatalogRowItemCard (val)
    -- upvalues: ItemCardThumbnail (val), getPriceLineContent (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local asset = a1.asset
    local id = asset.id
    local v3 = useLocalization(
        if not (ItemDisplayHelpers.shouldShowBundleParts(asset)) then
            {}
        else
            {
                bundleParts = {"Feature.Catalog.Label.UsingBundleParts", count = asset.bundlePartsCount},
            }
    )
    local v4 = ItemDisplayHelpers.getThumbnailUrl(asset)
    local createElement = React.createElement
    local v5 = {
        tag = "row align-y-top gap-medium",
        Size = UDim2.new(1, 0, 0, a1.rowHeight),
        LayoutOrder = a1.index,
    }
    local v6 = {}

    if not FFlagProfileInspectAvatarBuyAll then
        local createElement_2 = React.createElement
        local v7 = {label = "", LayoutOrder = 1}
        local isPurchasable = a1.isPurchasable and a1.isChecked
        v7.isChecked = isPurchasable
        v7.isDisabled = not a1.isPurchasable
        v7.size = InputSize.Small

        function v7.onActivated(a1_2) -- Line: 70; upvalues: a1 (val), id (val); types: a1_2: boolean
            a1.onToggleItem(id)
        end

        v1 = createElement_2(Checkbox, v7)
    else
        v1 = nil
    end

    v6.ItemCheckbox = v1
    local createElement_3 = React.createElement
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {tag = "size-full", title = asset.name}
    v9.presentationSlot = React.createElement(
        ItemCardThumbnail,
        {url = v4}
    )
    v9.creator = if not asset.creator or not asset.creator.creatorName then
        nil
    else
        {
            name = asset.creator.creatorName,
            verified = asset.creator.creatorHasVerifiedBadge,
        }
    v9.itemSubType = ItemDisplayHelpers.getItemTypeDisplayName(asset, a1.localizedStrings)
    v9.bundlePartsText = v3.bundleParts
    v9.priceLineContent = getPriceLineContent(
        asset,
        v2,
        a1.priceStatusLocalized,
        {isShopContext = true}
    )
    v9.headerSize = UDim2.fromOffset(a1.rowHeight, a1.rowHeight)
    v9.footerSize = UDim2.fromScale(0, 1)
    v9.footerAutomaticSize = Enum.AutomaticSize.X

    function v9.onActivated() -- Line: 99; upvalues: a1 (val), id (val), asset (val)
        a1.openItemDetails(id, asset.itemType or "Asset", a1.index)
    end

    v8.Card = createElement_4(CatalogRowItemCard, v9)
    v6.ItemCard = createElement_3(
        View,
        {tag = "fill size-0-full", LayoutOrder = 2},
        v8
    )

    return createElement(View, v5, v6)
end