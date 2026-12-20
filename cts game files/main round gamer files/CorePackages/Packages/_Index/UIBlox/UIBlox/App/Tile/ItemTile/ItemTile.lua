-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemTile
-- Decompile time: 9.67 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local Images = require(Parent_2.App.ImageSet.Images)
local ItemRestrictionStatus = require(Parent_4.ItemRestrictionStatus)
local ItemTileStatusIcon = require(Parent_4.ItemTileStatusIcon)
local ItemTileStatus = require(Parent_4.ItemTileStatus)
local ItemTileEnums = require(Parent.Enum.ItemTileEnums)
local ItemIcon = require(Parent_4.ItemIcon)
local Tile = require(Parent.BaseTile.Tile)
local u44 = React.PureComponent:extend("ItemTile")

local function tileBannerUseValidator(a1) -- Line: 22
    if a1.bannerText and a1.footer then
        return false, "A custom footer and bannerText can't be used together"
    end

    return true
end

local strictInterface = t.strictInterface
local v1 = {
    footer = t.optional(t.table),
    name = t.optional(t.string),
    nameTextColor = t.optional(t.Color3),
    nameTextTransparency = t.optional(t.number),
    subtitle = t.optional(t.string),
    titleTextLineCount = t.optional(t.integer),
    innerPadding = t.optional(t.integer),
    titleTopPadding = t.optional(t.integer),
    subtitleTopPadding = t.optional(t.integer),
    footerTopPadding = t.optional(t.integer),
    onActivated = t.optional(t.callback),
    thumbnail = t.optional(t.string),
    backgroundImage = t.optional(t.union(t.string, t.table)),
    bannerText = t.optional(t.string),
    itemIconType = t.optional(ItemTileEnums.ItemIconType.isEnumValue),
    isSelected = t.optional(t.boolean),
    Selectable = t.optional(t.boolean),
    multiSelect = t.optional(t.boolean),
    isPremium = t.optional(t.boolean),
    restrictionTypes = t.optional(t.map(ItemTileEnums.Restriction.isEnumValue, t.boolean)),
    restrictionInfo = t.optional(t.table),
    hasRoundedCorners = t.optional(t.boolean),
    statusText = t.optional(t.string),
    statusStyle = t.optional(ItemTileEnums.StatusStyle.isEnumValue),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    thumbnailRef = t.optional(t.table),
    textButtonRef = t.optional(t.table),
    inputBindings = t.optional(t.table),
    useMaxTitleHeight = t.optional(t.boolean),
    addSubtitleSpace = t.optional(t.boolean),
    titleFontStyle = t.optional(t.table),
    renderTileInset = t.optional(t.callback),
    hasVerifiedBadge = t.optional(t.boolean),
}
v1[React.Tag] = (t.optional(t.string))
v1.aspectRatio = t.optional(t.number)
v1.scaleType = t.optional(t.enum(Enum.ScaleType))
v1.onThumbnailLoaded = t.optional(t.callback)
v1.isRoactGamepadEnabled = t.optional(t.boolean)
u44.validateProps = strictInterface(v1)
u44.defaultProps = {
    titleTextLineCount = 2,
    innerPadding = 8,
    isSelected = false,
    multiSelect = false,
    isPremium = false,
    hasRoundedCorners = true,
    Selectable = false,
    isRoactGamepadEnabled = true,
}

local function isIconStatusStyle(a1) -- Line: 155; upvalues: ItemTileEnums (val)
    local v1 = true

    if a1 ~= ItemTileEnums.StatusStyle.PendingIcon then
        v1 = a1 == ItemTileEnums.StatusStyle.AlertIcon
    end

    return v1
end

function u44.render(a1)
    -- Line: 159
    -- upvalues: tileBannerUseValidator (val), React (val), ItemIcon (val), ItemRestrictionStatus (val)
    -- upvalues: ItemTileStatus (val), ItemTileEnums (val), ItemTileStatusIcon (val), Tile (val), Images (val)
    assert((tileBannerUseValidator(a1.props)))

    local footer = a1.props.footer
    local bannerText = a1.props.bannerText
    local hasRoundedCorners = a1.props.hasRoundedCorners
    local innerPadding = a1.props.innerPadding
    local isPremium = a1.props.isPremium
    local isSelected = a1.props.isSelected
    local multiSelect = a1.props.multiSelect
    local itemIconType = a1.props.itemIconType
    local name = a1.props.name
    local nameTextColor = a1.props.nameTextColor
    local nameTextTransparency = a1.props.nameTextTransparency
    local subtitle = a1.props.subtitle
    local titleTopPadding = a1.props.titleTopPadding
    local subtitleTopPadding = a1.props.subtitleTopPadding
    local footerTopPadding = a1.props.footerTopPadding
    local onActivated = a1.props.onActivated
    local restrictionInfo = a1.props.restrictionInfo
    local restrictionTypes = a1.props.restrictionTypes
    local statusStyle = a1.props.statusStyle
    local statusText = a1.props.statusText
    local titleTextLineCount = a1.props.titleTextLineCount
    local thumbnail = a1.props.thumbnail
    local backgroundImage = a1.props.backgroundImage
    local useMaxTitleHeight = a1.props.useMaxTitleHeight
    local addSubtitleSpace = a1.props.addSubtitleSpace
    local Selectable = a1.props.Selectable
    local titleFontStyle = a1.props.titleFontStyle
    local renderTileInset = a1.props.renderTileInset
    local aspectRatio = a1.props.aspectRatio
    local scaleType = a1.props.scaleType
    local v1 = false
    local v2 = {}

    if itemIconType then
        v1 = true
        v2.ItemIconType = React.createElement(
            ItemIcon,
            {itemIconType = itemIconType}
        )
    end

    if restrictionTypes then
        v1 = true
        v2.RestrictionStatus = React.createElement(
            ItemRestrictionStatus,
            {restrictionInfo = restrictionInfo, restrictionTypes = restrictionTypes}
        )
    end

    if statusText then
        v1 = true
        v2.Status = React.createElement(
            ItemTileStatus,
            {statusStyle = statusStyle, statusText = statusText}
        )
    end

    local v3 = true

    if statusStyle ~= ItemTileEnums.StatusStyle.PendingIcon then
        v3 = statusStyle == ItemTileEnums.StatusStyle.AlertIcon
    end

    if v3 then
        v1 = true
        v2.Status = React.createElement(
            ItemTileStatusIcon,
            {statusStyle = statusStyle}
        )
    end

    local createElement_5 = React.createElement
    local v4 = {
        bannerText = bannerText,
        footer = footer,
        hasRoundedCorners = hasRoundedCorners,
        innerPadding = innerPadding,
        isSelected = isSelected,
        Selectable = Selectable,
        multiSelect = multiSelect,
        name = name,
        nameTextColor = nameTextColor,
        nameTextTransparency = nameTextTransparency,
        subtitle = subtitle,
        titleTopPadding = titleTopPadding,
        subtitleTopPadding = subtitleTopPadding,
        footerTopPadding = footerTopPadding,
        onActivated = onActivated,
        thumbnail = thumbnail,
        backgroundImage = backgroundImage,
    }
    v4.thumbnailOverlayComponents = v1 and v2 or nil
    v4.titleIcon = isPremium and Images["icons/status/premium_small"] or nil
    v4.titleTextLineCount = titleTextLineCount
    v4.useMaxTitleHeight = useMaxTitleHeight
    v4.addSubtitleSpace = addSubtitleSpace
    v4.titleFontStyle = titleFontStyle
    v4.renderTileInset = renderTileInset
    v4.thumbnailAspectRatio = aspectRatio
    v4.thumbnailScaleType = scaleType
    v4.hasVerifiedBadge = a1.props.hasVerifiedBadge
    v4.NextSelectionLeft = a1.props.NextSelectionLeft
    v4.NextSelectionRight = a1.props.NextSelectionRight
    v4.NextSelectionUp = a1.props.NextSelectionUp
    v4.NextSelectionDown = a1.props.NextSelectionDown
    v4.textButtonRef = a1.props.textButtonRef
    v4.inputBindings = a1.props.inputBindings
    v4.ref = a1.props.thumbnailRef
    v4[React.Tag] = a1.props[React.Tag]
    v4.onThumbnailLoaded = a1.props.onThumbnailLoaded
    v4.isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled

    return createElement_5(Tile, v4)
end

return React.forwardRef(function(a1, a2) -- Line: 270; upvalues: React (val), u44 (val), Cryo (val)
    return React.createElement(
        u44,
        Cryo.Dictionary.join(
            a1,
            {thumbnailRef = a2}
        )
    )
end)