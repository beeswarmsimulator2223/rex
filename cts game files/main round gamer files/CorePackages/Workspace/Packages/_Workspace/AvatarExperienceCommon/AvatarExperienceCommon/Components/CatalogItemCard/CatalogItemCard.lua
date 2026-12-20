-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCard
-- Decompile time: 112.62 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local Responsive = require(Parent.Responsive)
local ItemCardComponents = AvatarExperienceUIKit.ItemCardComponents
local ItemCardFooter = ItemCardComponents.ItemCardFooter
local ItemCardHeader = ItemCardComponents.ItemCardHeader
local ItemCard = ItemCardComponents.ItemCard
local ItemCardBadge = ItemCardComponents.ItemCardBadge
local ItemCardStatus = ItemCardComponents.ItemCardStatus
local ItemCardHeaderCornersOverlay = ItemCardComponents.ItemCardHeaderCornersOverlay
local ItemCardPriceLine = ItemCardComponents.ItemCardPriceLine
local ItemCardIcon = ItemCardComponents.ItemCardIcon
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local BadgeSize = Foundation.Enums.BadgeSize
local IconSize = Foundation.Enums.IconSize
local Icon = Foundation.Icon
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local IndicatorStack = require(AvatarExperienceCommon.Components.IndicatorStack.IndicatorStack)
local shouldRenderIndicatorStack = require(AvatarExperienceCommon.Utils.shouldRenderIndicatorStack)
local LicensingBadge = require(AvatarExperienceCommon.Components.LicensingBadge.LicensingBadge)

require(script.Parent.Enums.CatalogItemCardItemTypeEnum)
require(script.Parent.Enums.CatalogItemCardItemInfoEnum)

local CatalogItemCardStatusIconTypeEnum = require(script.Parent.Enums.CatalogItemCardStatusIconTypeEnum)
local ItemStatusTypeEnum = require(script.Parent.Enums.ItemStatusTypeEnum)
local CatalogItemCardBadgeMaps = require(script.Parent.CatalogItemCardBadgeMaps)
local CatalogItemCardSelectedOverlay = require(script.Parent.CatalogItemCardSelectedOverlay)
local useSelectedOverlayButton = require(script.Parent.useSelectedOverlayButton)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXInventoryDurablesSupport = AvatarExperienceFlags.FFlagAXInventoryDurablesSupport
local FFlagAXModeratedItemIconUpdates = AvatarExperienceFlags.FFlagAXModeratedItemIconUpdates
local FFlagAXShowFaeUpsell = AvatarExperienceFlags.FFlagAXShowFaeUpsell
local FFlagAXFixBadgeStatusConfigOptions = AvatarExperienceFlags.FFlagAXFixBadgeStatusConfigOptions
local FFlagAXRemoveDynamicHeadBadge = AvatarExperienceFlags.FFlagAXRemoveDynamicHeadBadge
local FFlagAXMarketplaceItemCardIndicatorStack = AvatarExperienceFlags.FFlagAXMarketplaceItemCardIndicatorStack
local FFlagAXMarketplaceLicensingItemCards = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemCards
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

require(Parent.AvatarExperienceModel)

local DURABLE_ICON = CatalogItemCardBadgeMaps.DURABLE_ICON
local FAE_ICON = CatalogItemCardBadgeMaps.FAE_ICON
local itemTypeToContentMap = CatalogItemCardBadgeMaps.itemTypeToContentMap
local itemInfoIconMap = CatalogItemCardBadgeMaps.itemInfoIconMap
local itemStatusIconTypeToIconMap = CatalogItemCardBadgeMaps.itemStatusIconTypeToIconMap

local function selectIsPortrait(a1) -- Line: 106; upvalues: Responsive (val)
    return a1.DeviceOrientation == Responsive.Keys.Portrait
end

local function buildBadgeStatusContent(a1, a2) -- Line: 110; types: a1: string?, a2: string?
    local v1 = {{type = "icon", icon = a1}}

    if a2 then
        table.insert(
            v1,
            {type = "text", text = a2}
        )
    end

    return v1
end

local function buildItemStatusContent(a1, a2, a3, a4)
    -- Line: 123
    -- upvalues: ItemStatusTypeEnum (val), FFlagAXFixBadgeStatusConfigOptions (val), FFlagAXShowFaeUpsell (val)
    -- upvalues: buildBadgeStatusContent (val), CatalogItemCardStatusIconTypeEnum (val)
    -- upvalues: FFlagAXInventoryDurablesSupport (val), DURABLE_ICON (val)
    -- types: a1: table?, a2: string?, a3: string?, a4: boolean?
    if not a1 then
        if FFlagAXInventoryDurablesSupport and a3 then
            return {
                type = "badge",
                displayBorder = true,
                content = {{type = "icon", icon = DURABLE_ICON}, {type = "text", text = a3}},
            }
        end

        return nil
    end

    local v1 = if a1.type ~= ItemStatusTypeEnum.Badge then
        nil
    else
        if FFlagAXFixBadgeStatusConfigOptions then
            buildBadgeStatusContent(a2, a1.text)
        else
            if not FFlagAXShowFaeUpsell then
                {{type = "icon", icon = a2}, {type = "text", text = a1.text}}
            else
                buildBadgeStatusContent(a2, a1.text)

    if a1.type == ItemStatusTypeEnum.Text and a1.text then
        return {type = "text", text = a1.text}
    end

    if a1.type == ItemStatusTypeEnum.Badge and v1 then
        return {type = "badge", displayBorder = true, content = v1}
    end

    if a2 then
        return {type = "icon", icon = a2}
    end

    if a4 and a1.iconType ~= CatalogItemCardStatusIconTypeEnum.Moderated then
        if FFlagAXInventoryDurablesSupport and a3 then
            return {
                type = "badge",
                displayBorder = true,
                content = {{type = "icon", icon = DURABLE_ICON}, {type = "text", text = a3}},
            }
        end

        return nil
    end

    return nil
end

local function buildSelectedOverlayBadge(a1, a2, a3)
    -- Line: 168
    -- upvalues: FFlagAXShowFaeUpsell (val), CatalogItemCardStatusIconTypeEnum (val), FAE_ICON (val)
    -- upvalues: FFlagAXInventoryDurablesSupport (val), DURABLE_ICON (val)
    -- types: a1: table?, a2: string?, a3: string?
    local iconType = a1 and a1.iconType
    local text = a1 and a1.text

    if FFlagAXShowFaeUpsell and iconType == CatalogItemCardStatusIconTypeEnum.FAE then
        return {icon = FAE_ICON}
    end

    if a2 and text then
        return {icon = a2, text = text}
    end

    if FFlagAXInventoryDurablesSupport
        and a3
        and iconType ~= CatalogItemCardStatusIconTypeEnum.Moderated then
        return {icon = DURABLE_ICON, text = a3}
    end

    return nil
end

local function SelectedIndicatorCorners(a1)
    -- Line: 195
    -- upvalues: useSelectedOverlayButton (val), React (val), ItemCardHeaderCornersOverlay (val)
    -- upvalues: FFlagAXMarketplaceLicensingItemCards (val)
    -- types: a1: table
    local v1 = useSelectedOverlayButton(a1.hasOverlayButton)
    return React.createElement(
        ItemCardHeaderCornersOverlay,
        {
            topLeftSlot = if not FFlagAXMarketplaceLicensingItemCards then nil else a1.topLeftSlot,
            bottomRightSlot = a1.bottomRightSlot,
            bottomInset = if not v1.isVisible then nil else v1.occupiedHeight,
            constrainTopLeftSlot = FFlagAXMarketplaceLicensingItemCards and a1.topLeftSlot ~= nil,
        }
    )
end

return (React.forwardRef(function(a1, a2)
    -- Line: 210
    -- upvalues: FFlagAXModeratedItemIconUpdates (val), FFlagAXMarketplaceLicensingItemCards (val), useTokens (val)
    -- upvalues: React (val), itemInfoIconMap (val), itemTypeToContentMap (val), useSelector (val)
    -- upvalues: selectIsPortrait (val), ItemStatusTypeEnum (val), itemStatusIconTypeToIconMap (val)
    -- upvalues: LicensingBadge (val), BadgeSize (val), FFlagAXMarketplaceItemCardIndicatorStack (val)
    -- upvalues: buildItemStatusContent (val), shouldRenderIndicatorStack (val), IndicatorStack (val), Foundation (val)
    -- upvalues: Icon (val), IconSize (val), ItemCard (val), ItemCardHeader (val), SelectedIndicatorCorners (val)
    -- upvalues: ItemCardHeaderCornersOverlay (val), CatalogItemCardSelectedOverlay (val)
    -- upvalues: FFlagAXFixBadgeStatusConfigOptions (val), buildSelectedOverlayBadge (val), FFlagAXShowFaeUpsell (val)
    -- upvalues: CatalogItemCardStatusIconTypeEnum (val), FAE_ICON (val), FFlagAXInventoryDurablesSupport (val)
    -- upvalues: DURABLE_ICON (val), ItemCardStatus (val), ItemCardBadge (val), buildBadgeStatusContent (val)
    -- upvalues: ItemCardIcon (val), FFlagAXRemoveDynamicHeadBadge (val), ItemCardFooter (val)
    -- upvalues: FFlagAXEnableInventorySearch (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local u4 = if FFlagAXModeratedItemIconUpdates then
        useTokens()
    else
        if not FFlagAXMarketplaceLicensingItemCards then nil else useTokens()
    local v7 = false
    local v8 = a2
    local v9 = nil

    if FFlagAXMarketplaceLicensingItemCards then
        local u20
        local Size_3000 = u4.Size.Size_3000
        v6, u20 = React.useState(false)
        v7 = v6
        local u25 = React.useRef(v6)
        local u29 = React.useRef(nil)
        v8 = u29

        React.useImperativeHandle(
            a2,
            function() -- Line: 224; upvalues: u29 (val)
                return u29.current
            end,
            {}
        )

        v1 = {Size_3000}
        local u42 = React.useCallback(
            function(a1) -- Line: 227; upvalues: Size_3000 (val), u25 (val), u20 (val); types: a1: userdata
                local X = a1.AbsoluteSize.X

                if X == 0 then
                    return
                end

                local v1 = X <= Size_3000

                if v1 ~= u25.current then
                    u25.current = v1
                    u20(v1)
                end
            end,
            v1
        )
        v9 = u42
        v2 = {u42}

        React.useLayoutEffect(
            function() -- Line: 240; upvalues: u29 (val), u42 (val)
                if u29.current then
                    u42(u29.current)
                end
            end,
            v2
        )
    end

    local title = a1.title or a1.creator or a1.priceLineContent
    v6 = if not a1.itemInfo then nil else itemInfoIconMap[a1.itemInfo]
    local v10 = if not a1.itemType then nil else itemTypeToContentMap[a1.itemType]
    local u72 = if not FFlagAXModeratedItemIconUpdates then nil else useSelector(selectIsPortrait)
    local v11 = if not a1.itemStatus then
        nil
    else
        if a1.itemStatus.type == ItemStatusTypeEnum.Icon then
            if not a1.itemStatus.iconType then
                nil
            else
                itemStatusIconTypeToIconMap[a1.itemStatus.iconType]
        else
            if a1.itemStatus.type ~= ItemStatusTypeEnum.Badge then
                nil
            else
                if not a1.itemStatus.iconType then
                    nil
                else
                    itemStatusIconTypeToIconMap[a1.itemStatus.iconType]
    local backgroundLayers = a1.backgroundLayers
    local v12 = false

    if backgroundLayers ~= nil then
        v12 = #backgroundLayers > 0
    end

    if not FFlagAXMarketplaceLicensingItemCards or not a1.itemLicensingInfo then
        v1 = nil
    else
        local createElement = React.createElement
        v3 = {isInteractive = false, itemLicensingInfo = a1.itemLicensingInfo}
        local XSmall = if not v7 then BadgeSize.Small else BadgeSize.XSmall
        v3.passiveSize = XSmall
        v1 = createElement(LicensingBadge, v3)
    end

    v2 = nil

    if FFlagAXMarketplaceItemCardIndicatorStack then
        v3 = buildItemStatusContent(a1.itemStatus, v11, a1.expirationTime, a1.isSelected)
        v2 = if not shouldRenderIndicatorStack(v3, v10) then
            nil
        else
            React.createElement(
                IndicatorStack,
                {statusContent = v3, itemTypeContent = v10}
            )
    end

    local function renderPresentationSlot()
        -- Line: 282
        -- upvalues: a1 (val), ItemStatusTypeEnum (upval), React (upval), Foundation (upval)
        -- upvalues: FFlagAXModeratedItemIconUpdates (upval), Icon (upval), itemStatusIconTypeToIconMap (upval)
        -- upvalues: u4 (val), u72 (val), IconSize (upval)
        if a1.itemStatus and a1.itemStatus.type == ItemStatusTypeEnum.Placeholder then
            local v1

            if not a1.itemStatus.iconType then
                return nil
            end

            local createElement = React.createElement
            local View = Foundation.View
            local v2 = {}

            if not FFlagAXModeratedItemIconUpdates then
                v1 = React.createElement(
                    Foundation.Image,
                    {
                        Image = itemStatusIconTypeToIconMap[a1.itemStatus.iconType],
                        Size = UDim2.fromScale(0.33, 0.33),
                    }
                )
            else
                local createElement_2 = React.createElement
                local v3 = {
                    name = itemStatusIconTypeToIconMap[a1.itemStatus.iconType],
                    style = u4.Color.Content.Muted,
                    size = if not u72 then 40 else IconSize.Large,
                }
                v1 = createElement_2(Icon, v3)
            end

            v2.icon = v1

            return createElement(
                View,
                {tag = "size-full clip radius-medium row align-x-center align-y-center"},
                v2
            )
        end

        return a1.presentationSlot
    end

    local createElement_3 = React.createElement
    local v13 = {
        onActivated = a1.onActivated,
        isDisabled = a1.isDisabled,
        ref = v8,
        Size = a1.Size,
        AutomaticSize = a1.AutomaticSize,
        LayoutOrder = a1.LayoutOrder,
        tag = a1.tag,
        Selectable = a1.Selectable,
        showSelectionBorderWithBackground = a1.isSelected,
        backgroundLayers = backgroundLayers,
        imageScaleType = a1.imageScaleType,
        onAbsoluteSizeChanged = v9,
    }
    local createElement_4 = React.createElement
    local v14 = {aspectRatio = a1.headerAspectRatio}

    if FFlagAXMarketplaceItemCardIndicatorStack then
        local v15
        local createElement_5 = React.createElement
        local Fragment = React.Fragment
        v5 = {}

        if not a1.isSelected or not v2 then
            v15 = React.createElement(
                ItemCardHeaderCornersOverlay,
                {topLeftSlot = v1, bottomRightSlot = v2, constrainTopLeftSlot = v1 ~= nil}
            )
        else
            local createElement_6 = React.createElement
            local v16 = {topLeftSlot = v1, bottomRightSlot = v2}
            local v17 = false

            if a1.onOverlayButtonActivated ~= nil then
                v17 = a1.overlayButtonText ~= nil
            end

            v16.hasOverlayButton = v17
            v15 = createElement_6(SelectedIndicatorCorners, v16)
        end

        v5.CatalogItemCardCorners = v15

        if not a1.isSelected then
            v15 = nil
        else
            v15 = React.createElement(
                CatalogItemCardSelectedOverlay,
                if not a1.onOverlayButtonActivated or not a1.overlayButtonText then
                    if not v12 then nil else {suppressBorder = true}
                else
                    {
                        onActivated = a1.onOverlayButtonActivated,
                        buttonText = a1.overlayButtonText,
                        suppressBorder = v12,
                    }
            )
        end

        v5.CatalogItemCardSelection = v15
        v4 = createElement_5(Fragment, nil, v5)
    else
        local v18

        if not a1.isSelected then
            local createElement_10 = React.createElement
            v18 = {}

            if not a1.itemStatus then
                v5 = if not FFlagAXInventoryDurablesSupport then
                    if not v10 then nil else React.createElement(
                        ItemCardBadge,
                        {content = v10}
                    )
                else
                    if a1.expirationTime then
                        React.createElement(
                            ItemCardBadge,
                            {
                                displayBorder = true,
                                content = {
                                    {type = "icon", icon = DURABLE_ICON},
                                    {type = "text", text = a1.expirationTime},
                                },
                            }
                        )
                    else
                        if not v10 then nil else React.createElement(
                            ItemCardBadge,
                            {content = v10}
                        )
            elseif a1.itemStatus.type ~= ItemStatusTypeEnum.Text then
                if a1.itemStatus.type == ItemStatusTypeEnum.Badge then
                    v5 = React.createElement(
                        ItemCardBadge,
                        {
                            displayBorder = true,
                            content = if FFlagAXFixBadgeStatusConfigOptions then
                                buildBadgeStatusContent(v11, a1.itemStatus.text)
                            else
                                if not FFlagAXShowFaeUpsell then
                                    {
                                        {type = "icon", icon = v11},
                                        {type = "text", text = a1.itemStatus.text},
                                    }
                                else
                                    buildBadgeStatusContent(v11, a1.itemStatus.text),
                        }
                    )
                else
                    v5 = if not v11 then nil else React.createElement(
                        ItemCardIcon,
                        {icon = v11}
                    )
                end
            elseif a1.itemStatus.text then
                v5 = React.createElement(
                    ItemCardStatus,
                    {text = a1.itemStatus.text}
                )
            elseif a1.itemStatus.type == ItemStatusTypeEnum.Badge then
                v5 = React.createElement(
                    ItemCardBadge,
                    {
                        displayBorder = true,
                        content = if FFlagAXFixBadgeStatusConfigOptions then
                            buildBadgeStatusContent(v11, a1.itemStatus.text)
                        else
                            if not FFlagAXShowFaeUpsell then
                                {
                                    {type = "icon", icon = v11},
                                    {type = "text", text = a1.itemStatus.text},
                                }
                            else
                                buildBadgeStatusContent(v11, a1.itemStatus.text),
                    }
                )
            else
                v5 = if not v11 then nil else React.createElement(
                    ItemCardIcon,
                    {icon = v11}
                )
            end

            v18.topLeftSlot = v5
            v18.bottomRightSlot = if FFlagAXRemoveDynamicHeadBadge or not v6 then
                nil
            else
                React.createElement(
                    ItemCardBadge,
                    {content = {{type = "icon", icon = v6}}}
                )
            v4 = createElement_10(ItemCardHeaderCornersOverlay, v18)
        else
            local createElement_9 = React.createElement

            if not a1.onOverlayButtonActivated then
                v18 = if not FFlagAXInventoryDurablesSupport or not v11 then
                    if not v12 then nil else {suppressBorder = true}
                else
                    {itemStatusIcon = v11, suppressBorder = v12}
            elseif a1.overlayButtonText then
                v18 = {
                    onActivated = a1.onOverlayButtonActivated,
                    buttonText = a1.overlayButtonText,
                    suppressBorder = v12,
                }
                v18.badge = if FFlagAXFixBadgeStatusConfigOptions then
                    buildSelectedOverlayBadge(a1.itemStatus, v11, a1.expirationTime)
                else
                    if not FFlagAXShowFaeUpsell or not a1.itemStatus then
                        if not v11 or not a1.itemStatus then
                            if not FFlagAXInventoryDurablesSupport or not a1.expirationTime then
                                nil
                            else
                                if not a1.itemStatus then
                                    {icon = DURABLE_ICON, text = a1.expirationTime}
                                else
                                    if a1.itemStatus.iconType
                                        == CatalogItemCardStatusIconTypeEnum.Moderated then
                                        nil
                                    else
                                        {icon = DURABLE_ICON, text = a1.expirationTime}
                        else
                            if a1.itemStatus.text then
                                {icon = v11, text = a1.itemStatus.text}
                            else
                                if not FFlagAXInventoryDurablesSupport or not a1.expirationTime then
                                    nil
                                else
                                    if not a1.itemStatus then
                                        {icon = DURABLE_ICON, text = a1.expirationTime}
                                    else
                                        if a1.itemStatus.iconType
                                            == CatalogItemCardStatusIconTypeEnum.Moderated then
                                            nil
                                        else
                                            {icon = DURABLE_ICON, text = a1.expirationTime}
                    else
                        if a1.itemStatus.iconType == CatalogItemCardStatusIconTypeEnum.FAE then
                            {icon = FAE_ICON}
                        else
                            if not v11 or not a1.itemStatus then
                                if not FFlagAXInventoryDurablesSupport or not a1.expirationTime then
                                    nil
                                else
                                    if not a1.itemStatus then
                                        {icon = DURABLE_ICON, text = a1.expirationTime}
                                    else
                                        if a1.itemStatus.iconType
                                            == CatalogItemCardStatusIconTypeEnum.Moderated then
                                            nil
                                        else
                                            {icon = DURABLE_ICON, text = a1.expirationTime}
                            else
                                if a1.itemStatus.text then
                                    {icon = v11, text = a1.itemStatus.text}
                                else
                                    if not FFlagAXInventoryDurablesSupport or not a1.expirationTime then
                                        nil
                                    else
                                        if not a1.itemStatus then
                                            {icon = DURABLE_ICON, text = a1.expirationTime}
                                        else
                                            if a1.itemStatus.iconType
                                                == CatalogItemCardStatusIconTypeEnum.Moderated then
                                                nil
                                            else
                                                {icon = DURABLE_ICON, text = a1.expirationTime}
            else
                v18 = if not FFlagAXInventoryDurablesSupport or not v11 then
                    if not v12 then nil else {suppressBorder = true}
                else
                    {itemStatusIcon = v11, suppressBorder = v12}
            end

            v4 = createElement_9(CatalogItemCardSelectedOverlay, v18)
        end
    end

    v14.overlaySlot = v4
    v14.BackgroundTransparency = if not backgroundLayers then nil else 1
    v14.Size = a1.headerSize
    v13.headerSlot = createElement_4(ItemCardHeader, v14, renderPresentationSlot())
    v13.footerSlot = if not title then
        nil
    else
        React.createElement(
            ItemCardFooter,
            {
                LayoutOrder = 2,
                title = a1.title,
                creatorName = if not a1.creator then nil else a1.creator.name,
                creatorHasVerifiedBadge = if not a1.creator then nil else a1.creator.verified,
                priceLineContent = a1.priceLineContent,
                titleTextSize = a1.titleTextSize,
                titleMaxLines = if not FFlagAXEnableInventorySearch then nil else a1.titleMaxLines,
            }
        )

    return createElement_3(ItemCard, v13)
end))