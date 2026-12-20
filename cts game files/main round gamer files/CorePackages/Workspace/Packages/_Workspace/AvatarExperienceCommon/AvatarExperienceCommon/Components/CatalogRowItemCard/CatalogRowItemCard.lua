-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogRowItemCard.CatalogRowItemCard
-- Decompile time: 19.79 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ItemCardComponents = require(Parent.AvatarExperienceUIKit).ItemCardComponents
local ItemCardHeader = ItemCardComponents.ItemCardHeader
local ItemCardBadge = ItemCardComponents.ItemCardBadge
local ItemCardStatus = ItemCardComponents.ItemCardStatus
local ItemCardHeaderCornersOverlay = ItemCardComponents.ItemCardHeaderCornersOverlay
local ItemCardIcon = ItemCardComponents.ItemCardIcon
local IndicatorStack = require(AvatarExperienceCommon.Components.IndicatorStack.IndicatorStack)
local shouldRenderIndicatorStack = require(AvatarExperienceCommon.Utils.shouldRenderIndicatorStack)
local LicensingBadge = require(AvatarExperienceCommon.Components.LicensingBadge.LicensingBadge)
local CatalogRowItemCardFooter = require(script.Parent.CatalogRowItemCardFooter)

require(script.Parent.Parent.CatalogItemCard.Enums.CatalogItemCardItemTypeEnum)
require(script.Parent.Parent.CatalogItemCard.Enums.CatalogItemCardItemInfoEnum)
require(script.Parent.Parent.CatalogItemCard.Enums.CatalogItemCardStatusIconTypeEnum)

local CatalogItemCardBadgeMaps = require(script.Parent.Parent.CatalogItemCard.CatalogItemCardBadgeMaps)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell
local FFlagAXMarketplaceItemCardIndicatorStack = AvatarExperienceFlags.FFlagAXMarketplaceItemCardIndicatorStack
local FFlagAXMarketplaceLicensingItemCards = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemCards
local FFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting

require(Parent.AvatarExperienceModel)
require(AvatarExperienceCommon.Types.TimedOptionType)

local FFlagAXEnableTimedOptionsForCatalogRowCard = AvatarExperienceFlags.FFlagAXEnableTimedOptionsForCatalogRowCard
local FFlagAXRemoveDynamicHeadBadge = AvatarExperienceFlags.FFlagAXRemoveDynamicHeadBadge
local itemTypeToContentMap = CatalogItemCardBadgeMaps.itemTypeToContentMap
local itemInfoIconMap = CatalogItemCardBadgeMaps.itemInfoIconMap
local itemStatusIconTypeToIconMap = if not FFlagAXMarketplaceItemCardIndicatorStack then
    CatalogItemCardBadgeMaps.rowItemStatusIconTypeToIconMap
else
    CatalogItemCardBadgeMaps.itemStatusIconTypeToIconMap

local function buildItemStatusContent(a1, a2) -- Line: 71; types: a1: table, a2: string?
    if a1.type == "text" then
        return {type = "text", text = a1.text}
    end

    if a1.type == "badge" then
        return {
            type = "badge",
            content = {{type = "icon", icon = a2}, {type = "text", text = a1.text}},
        }
    end

    if a2 then
        return {type = "icon", icon = a2}
    end

    return nil
end

return (React.forwardRef(function(a1, a2)
    -- Line: 133
    -- upvalues: useTokens (val), itemInfoIconMap (val), itemTypeToContentMap (val)
    -- upvalues: FFlagAXMarketplaceItemCardIndicatorStack (val), itemStatusIconTypeToIconMap (val)
    -- upvalues: FFlagAXMarketplaceLicensingItemCards (val), React (val), LicensingBadge (val), Foundation (val)
    -- upvalues: buildItemStatusContent (val), shouldRenderIndicatorStack (val), IndicatorStack (val)
    -- upvalues: ItemCardHeader (val), ItemCardHeaderCornersOverlay (val), ItemCardBadge (val), ItemCardStatus (val)
    -- upvalues: ItemCardIcon (val), FFlagAXRemoveDynamicHeadBadge (val), CatalogRowItemCardFooter (val)
    -- upvalues: FFlagAXDurables2Option (val), FFlagAXDurablesForMIS (val)
    -- upvalues: FFlagAXEnableTimedOptionsForCatalogRowCard (val), FFlagAXGifting (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = if not a1.itemInfo then nil else itemInfoIconMap[a1.itemInfo]
    local v4 = if not a1.itemType then nil else itemTypeToContentMap[a1.itemType]
    local v5 = if not a1.itemStatus then
        nil
    else
        if a1.itemStatus.type == "text" then
            nil
        else
            if a1.itemStatus.type == "icon" then
                itemStatusIconTypeToIconMap[a1.itemStatus.iconType]
            else
                if not FFlagAXMarketplaceItemCardIndicatorStack then
                    nil
                else
                    if a1.itemStatus.type ~= "badge" then
                        nil
                    else
                        itemStatusIconTypeToIconMap[a1.itemStatus.iconType]
    local v6 = if not FFlagAXMarketplaceLicensingItemCards or not a1.itemLicensingInfo then
        nil
    else
        React.createElement(
            LicensingBadge,
            {
                isInteractive = false,
                itemLicensingInfo = a1.itemLicensingInfo,
                passiveSize = Foundation.Enums.BadgeSize.XSmall,
            }
        )
    local v7 = nil

    if FFlagAXMarketplaceItemCardIndicatorStack then
        local v8 = if not a1.itemStatus then nil else buildItemStatusContent(a1.itemStatus, v5)
        v7 = if not shouldRenderIndicatorStack(v8, v4) then
            nil
        else
            React.createElement(
                IndicatorStack,
                {statusContent = v8, itemTypeContent = v4}
            )
    end

    local createElement_3 = React.createElement
    local v9 = {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0}
    local Activated = React.Event.Activated
    v9[Activated] = if not a1.isDisabled then a1.onActivated else nil
    v9.ref = a2
    v9.AutomaticSize = a1.AutomaticSize
    v9.LayoutOrder = a1.LayoutOrder
    v9.SelectionGroup = true
    v9.ClipsDescendants = false
    v9[React.Tag] = a1.tag
    local v10 = {
        HorizontalLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, v2.Gap.Medium),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v11 = {LayoutOrder = 1, aspectRatio = a1.headerAspectRatio, Size = a1.headerSize}

    if not FFlagAXMarketplaceItemCardIndicatorStack then
        local v12
        local createElement_7 = React.createElement
        local v13 = {}

        if not a1.itemStatus then
            v12 = if not a1.itemStatus then
                nil
            else
                if a1.itemStatus.type == "text" then
                    React.createElement(
                        ItemCardStatus,
                        {text = a1.itemStatus.text}
                    )
                else
                    if not v5 then nil else React.createElement(
                        ItemCardIcon,
                        {icon = v5}
                    )
        elseif a1.itemStatus.type == "badge" then
            v12 = React.createElement(
                ItemCardBadge,
                {
                    content = {
                        {
                            type = "icon",
                            icon = itemStatusIconTypeToIconMap[a1.itemStatus.iconType],
                        },
                        {type = "text", text = a1.itemStatus.text},
                    },
                }
            )
        else
            v12 = if not a1.itemStatus then
                nil
            else
                if a1.itemStatus.type == "text" then
                    React.createElement(
                        ItemCardStatus,
                        {text = a1.itemStatus.text}
                    )
                else
                    if not v5 then nil else React.createElement(
                        ItemCardIcon,
                        {icon = v5}
                    )
        end

        v13.topLeftSlot = v12
        v13.bottomLeftSlot = if not v4 then
            nil
        else
            React.createElement(
                ItemCardBadge,
                {content = v4}
            )
        v13.bottomRightSlot = if FFlagAXRemoveDynamicHeadBadge or not v3 then
            nil
        else
            React.createElement(
                ItemCardBadge,
                {content = {{type = "icon", icon = v3}}}
            )
        v1 = createElement_7(ItemCardHeaderCornersOverlay, v13)
    else
        v1 = React.createElement(
            ItemCardHeaderCornersOverlay,
            {topLeftSlot = v6, bottomRightSlot = v7, constrainTopLeftSlot = v6 ~= nil}
        )
    end

    v11.overlaySlot = v1
    v10.Header = createElement_5(ItemCardHeader, v11, a1.presentationSlot)
    local createElement_13 = React.createElement
    v11 = {LayoutOrder = 2, title = a1.title}
    v11.creatorName = if not a1.creator then nil else a1.creator.name
    v11.bundlePartsText = a1.bundlePartsText
    v11.itemSubType = a1.itemSubType
    v11.creatorHasVerifiedBadge = if not a1.creator then nil else a1.creator.verified
    v11.priceLineContent = a1.priceLineContent
    v11.itemStatusInCheckout = if not FFlagAXDurables2Option then nil else a1.itemStatusInCheckout
    v11.expirationTime = if FFlagAXDurablesForMIS then
        a1.expirationTime
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.expirationTime
    v11.isOwned = if FFlagAXDurablesForMIS then
        a1.isOwned
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.isOwned
    v11.timedOptions = if FFlagAXDurablesForMIS then
        a1.timedOptions
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.timedOptions
    v11.onTimedOptionPriceChanged = if FFlagAXDurablesForMIS then
        a1.onTimedOptionPriceChanged
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.onTimedOptionPriceChanged
    v11.selectedTimedOptionPrice = if FFlagAXDurablesForMIS then
        a1.selectedTimedOptionPrice
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.selectedTimedOptionPrice
    v11.setSelectedTimedOptionPrice = if FFlagAXDurablesForMIS then
        a1.setSelectedTimedOptionPrice
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.setSelectedTimedOptionPrice
    v11.selectedTimedOptionIndexInReducer = if FFlagAXDurablesForMIS then
        a1.selectedTimedOptionIndexInReducer
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.selectedTimedOptionIndexInReducer
    v11.wearTimeSelectedOptionInList = if FFlagAXDurablesForMIS then
        a1.wearTimeSelectedOptionInList
    else
        if not FFlagAXEnableTimedOptionsForCatalogRowCard then nil else a1.wearTimeSelectedOptionInList
    v11.onRemove = if not FFlagAXDurables2Option then nil else a1.onRemove
    v11.giftButton = if not FFlagAXGifting then nil else a1.giftButton
    v11.actionButton = if not FFlagAXIaBPlusExclusiveUpsell then nil else a1.actionButton
    v11.hideTimedOptionSelections = if not FFlagAXDurables2Option then nil else a1.hideTimedOptionSelections
    v11.Size = a1.footerSize
    v11.AutomaticSize = if not a1.footerAutomaticSize then
        Enum.AutomaticSize.Y
    else
        a1.footerAutomaticSize
    v11.offersLocalized = a1.offersLocalized
    v11.offerApplied = a1.offerApplied
    v11.showOfferPillTooltip = if not FFlagAXDurables2Option then nil else a1.showOfferPillTooltip
    v10.Footer = createElement_13(CatalogRowItemCardFooter, v11)

    return createElement_3("TextButton", v9, v10)
end))