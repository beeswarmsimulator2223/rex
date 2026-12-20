-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.Tile
-- Decompile time: 19.29 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local RoactGamepad = require(Parent_3.RoactGamepad)
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local validateFontInfo = require(Parent_2.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent_2.Core.Style.Validator.validateTypographyInfo)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local GetWrappedTextWithIcon = require(Parent_2.Core.Text.GetWrappedTextWithIcon)
local withTextSizeOffset = require(Parent_2.Core.Style.withTextSizeOffset)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local TileName = require(Parent_4.TileName)
local TileThumbnail = require(Parent_4.TileThumbnail)
local TileBanner = require(Parent_4.TileBanner)
local StyledTextLabel = require(Parent.Text.StyledTextLabel)
local Images = require(Parent_2.App.ImageSet.Images)
local Interactable = require(Parent_2.Core.Control.Interactable)
local u94 = UDim.new(0, 10)
local u99 = React.PureComponent:extend("Tile")
local strictInterface = t.strictInterface
local v1 = {
    footer = t.optional(t.table),
    name = t.optional(t.string),
    nameTextColor = t.optional(t.Color3),
    nameTextTransparency = t.optional(t.number),
    nameOverThumbnail = t.optional(t.boolean),
    titleRichText = t.optional(t.boolean),
    subtitle = t.optional(t.string),
    hasVerifiedBadge = t.optional(t.boolean),
    titleTextLineCount = t.optional(t.integer),
    innerPadding = t.optional(t.number),
    titleTopPadding = t.optional(t.number),
    subtitleTopPadding = t.optional(t.number),
    footerTopPadding = t.optional(t.number),
    onActivated = t.optional(t.callback),
    thumbnail = t.optional(t.union(t.string, t.table)),
    thumbnailSize = t.optional(t.UDim2),
    thumbnailFrameSize = t.optional(t.UDim2),
    thumbnailColor = t.optional(t.Color3),
    thumbnailTransparency = t.optional(t.number),
    thumbnailAspectRatio = t.optional(t.number),
    thumbnailScaleType = t.optional(t.enum(Enum.ScaleType)),
    bannerText = t.optional(t.string),
    backgroundImage = t.optional(t.union(t.string, t.table)),
    isSelected = t.optional(t.boolean),
    Selectable = t.optional(t.boolean),
    multiSelect = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    hasRoundedCorners = t.optional(t.boolean),
    titleIcon = t.optional(t.table),
    thumbnailOverlayComponents = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    thumbnailRef = t.optional(t.table),
    textButtonRef = t.optional(t.table),
    inputBindings = t.optional(t.table),
    useMaxTitleHeight = t.optional(t.boolean),
    addSubtitleSpace = t.optional(t.boolean),
    titleFontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    subtitleFontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    renderTileInset = t.optional(t.callback),
}
v1[React.Tag] = (t.optional(t.string))
v1.cursor = t.optional(t.any)
v1.isCircular = t.optional(t.boolean)
v1.horizontalAlignment = t.optional(t.EnumItem)
v1.openTypeFeatures = t.optional(t.string)
v1.onThumbnailLoaded = t.optional(t.callback)
v1.isRoactGamepadEnabled = t.optional(t.boolean)
u99.validateProps = t.intersection(
    strictInterface(v1),
    function(a1) -- Line: 176
        if a1.bannerText and a1.footer then
            return false, "A custom footer and bannerText can't be used together"
        end

        return true
    end
)
u99.defaultProps = {
    titleTextLineCount = 2,
    innerPadding = 8,
    titleTopPadding = 0,
    subtitleTopPadding = 0,
    footerTopPadding = 0,
    isSelected = false,
    multiSelect = false,
    isDisabled = false,
    hasRoundedCorners = true,
    Selectable = false,
    isCircular = false,
    titleRichText = false,
    isRoactGamepadEnabled = true,
    thumbnailFrameSize = UDim2.new(1, 0, 1, 0),
}

function u99.init(a1) -- Line: 204
    a1.state = {tileWidth = 0, tileHeight = 0}

    function a1.onAbsoluteSizeChange(a1_2) -- Line: 210; upvalues: a1 (val)
        a1:setState({tileWidth = a1_2.AbsoluteSize.X, tileHeight = a1_2.AbsoluteSize.Y})
    end
end

function u99.render(a1)
    -- Line: 220
    -- upvalues: withTextSizeOffset (val), withStyle (val), withSelectionCursorProvider (val)
    -- upvalues: GetFontFromFontStyle (val), Images (val), GetWrappedTextWithIcon (val), GetTextSize (val), React (val)
    -- upvalues: RoactGamepad (val), Interactable (val), CursorKind (val), TileThumbnail (val), u94 (val)
    -- upvalues: TileName (val), StyledTextLabel (val), TileBanner (val)
    local footer = a1.props.footer
    local name = a1.props.name
    local subtitle = a1.props.subtitle
    local hasVerifiedBadge = a1.props.hasVerifiedBadge
    local titleTextLineCount = a1.props.titleTextLineCount
    local innerPadding = a1.props.innerPadding
    local titleTopPadding = a1.props.titleTopPadding
    local subtitleTopPadding = a1.props.subtitleTopPadding
    local footerTopPadding = a1.props.footerTopPadding
    local onActivated = a1.props.onActivated
    local thumbnail = a1.props.thumbnail
    local thumbnailSize = a1.props.thumbnailSize
    local thumbnailFrameSize = a1.props.thumbnailFrameSize
    local thumbnailColor = a1.props.thumbnailColor
    local thumbnailTransparency = a1.props.thumbnailTransparency
    local bannerText = a1.props.bannerText
    local hasRoundedCorners = a1.props.hasRoundedCorners
    local isSelected = a1.props.isSelected
    local multiSelect = a1.props.multiSelect
    local isDisabled = a1.props.isDisabled
    local titleIcon = a1.props.titleIcon
    local thumbnailOverlayComponents = a1.props.thumbnailOverlayComponents
    local backgroundImage = a1.props.backgroundImage
    local useMaxTitleHeight = a1.props.useMaxTitleHeight
    local addSubtitleSpace = a1.props.addSubtitleSpace
    local horizontalAlignment = a1.props.horizontalAlignment

    return withTextSizeOffset(function(a1_2)
        -- Line: 248
        -- upvalues: withStyle (upval), withSelectionCursorProvider (upval), a1 (val), titleTextLineCount (val)
        -- upvalues: innerPadding (val), titleTopPadding (val), addSubtitleSpace (val), useMaxTitleHeight (val)
        -- upvalues: name (val), GetFontFromFontStyle (upval), titleIcon (val), Images (upval)
        -- upvalues: GetWrappedTextWithIcon (upval), GetTextSize (upval), subtitle (val), footer (val), bannerText (val)
        -- upvalues: React (upval), isDisabled (val), onActivated (val), RoactGamepad (upval), Interactable (upval)
        -- upvalues: CursorKind (upval), horizontalAlignment (val), thumbnailFrameSize (val), TileThumbnail (upval)
        -- upvalues: thumbnail (val), hasRoundedCorners (val), u94 (upval), isSelected (val), multiSelect (val)
        -- upvalues: thumbnailOverlayComponents (val), thumbnailSize (val), thumbnailColor (val)
        -- upvalues: thumbnailTransparency (val), backgroundImage (val), subtitleTopPadding (val), TileName (upval)
        -- upvalues: hasVerifiedBadge (val), StyledTextLabel (upval), footerTopPadding (val), TileBanner (upval)
        return withStyle(function(a1_3)
            -- Line: 249
            -- upvalues: withSelectionCursorProvider (upval), a1 (upval), titleTextLineCount (upval), a1_2 (val)
            -- upvalues: innerPadding (upval), titleTopPadding (upval), addSubtitleSpace (upval)
            -- upvalues: useMaxTitleHeight (upval), name (upval), GetFontFromFontStyle (upval), titleIcon (upval)
            -- upvalues: Images (upval), GetWrappedTextWithIcon (upval), GetTextSize (upval), subtitle (upval)
            -- upvalues: footer (upval), bannerText (upval), React (upval), isDisabled (upval), onActivated (upval)
            -- upvalues: RoactGamepad (upval), Interactable (upval), CursorKind (upval), horizontalAlignment (upval)
            -- upvalues: thumbnailFrameSize (upval), TileThumbnail (upval), thumbnail (upval), hasRoundedCorners (upval)
            -- upvalues: u94 (upval), isSelected (upval), multiSelect (upval), thumbnailOverlayComponents (upval)
            -- upvalues: thumbnailSize (upval), thumbnailColor (upval), thumbnailTransparency (upval)
            -- upvalues: backgroundImage (upval), subtitleTopPadding (upval), TileName (upval), hasVerifiedBadge (upval)
            -- upvalues: StyledTextLabel (upval), footerTopPadding (upval), TileBanner (upval)
            return withSelectionCursorProvider(function(a1_4)
                -- Line: 250
                -- upvalues: a1_3 (val), a1 (upval), titleTextLineCount (upval), a1_2 (upval), innerPadding (upval)
                -- upvalues: titleTopPadding (upval), addSubtitleSpace (upval), useMaxTitleHeight (upval), name (upval)
                -- upvalues: GetFontFromFontStyle (upval), titleIcon (upval), Images (upval)
                -- upvalues: GetWrappedTextWithIcon (upval), GetTextSize (upval), subtitle (upval), footer (upval)
                -- upvalues: bannerText (upval), React (upval), isDisabled (upval), onActivated (upval)
                -- upvalues: RoactGamepad (upval), Interactable (upval), CursorKind (upval), horizontalAlignment (upval)
                -- upvalues: thumbnailFrameSize (upval), TileThumbnail (upval), thumbnail (upval)
                -- upvalues: hasRoundedCorners (upval), u94 (upval), isSelected (upval), multiSelect (upval)
                -- upvalues: thumbnailOverlayComponents (upval), thumbnailSize (upval), thumbnailColor (upval)
                -- upvalues: thumbnailTransparency (upval), backgroundImage (upval), subtitleTopPadding (upval)
                -- upvalues: TileName (upval), hasVerifiedBadge (upval), StyledTextLabel (upval)
                -- upvalues: footerTopPadding (upval), TileBanner (upval)
                local v1, v2, v3
                local Font = a1_3.Font
                local Theme = a1_3.Theme
                local tileHeight = a1.state.tileHeight
                local tileWidth = a1.state.tileWidth
                local titleFontStyle = a1.props.titleFontStyle or Font.Header2
                local titleRichText = a1.props.titleRichText
                local subtitleFontStyle = a1.props.subtitleFontStyle or Font.CaptionHeader
                local FontSize = if not titleFontStyle.RelativeSize then
                    titleFontStyle.FontSize
                else
                    Font.BaseSize * titleFontStyle.RelativeSize
                local FontSize_2 = if not subtitleFontStyle.RelativeSize then
                    subtitleFontStyle.FontSize
                else
                    Font.BaseSize * subtitleFontStyle.RelativeSize

                math.ceil(FontSize * titleTextLineCount)

                local v4 = math.ceil((FontSize + a1_2) * titleTextLineCount)
                local v5 = tileHeight - tileWidth / (a1.props.thumbnailAspectRatio or 1)
                    - innerPadding
                    - v4
                    - innerPadding
                    - titleTopPadding

                Vector2.new(0, 0)

                local v6 = 0

                if not addSubtitleSpace then
                    if not useMaxTitleHeight then
                        v2 = name or ""
                        local v7 = GetFontFromFontStyle(titleFontStyle)

                        if titleIcon then
                            v3 = titleIcon.ImageRectSize.X / Images.ImagesResolutionScale
                            v2 = GetWrappedTextWithIcon(v2, FontSize, v7, v3, 4)
                        end

                        v1 = GetTextSize(v2, FontSize, v7, Vector2.new(tileWidth, v4))
                        v1 = Vector2.new(v1.X, (math.min(v1.Y, v4)))
                    else
                        v1 = Vector2.new(0, v4)
                    end

                    if subtitle ~= nil and subtitle ~= "" then
                        v6 = (math.ceil(FontSize_2)) + a1_2
                        v5 = v5 - v6
                    end
                else
                    v1 = Vector2.new(0, v4)
                    v6 = (math.ceil(FontSize_2)) + a1_2
                    v5 = v5 - v6
                end

                v5 = math.max(0, v5)
                v2 = true

                if footer == nil then
                    v2 = bannerText ~= nil
                end

                local renderTileInset = a1.props.renderTileInset
                v3 = UDim2.new(1, 0, 0, v1.Y + v6 + titleTopPadding)
                local v8 = nil

                if a1.props.nameOverThumbnail then
                    v3 = UDim2.new(0, tileWidth - 10, 0, -(v1.Y + 20))
                    v8 = React.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, 10)}
                    )
                end

                local inputBindings = a1.props.inputBindings

                if not inputBindings then
                    inputBindings = not (isDisabled or not onActivated)
                        and {
                            Activate = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, onActivated),
                        }
                        or nil
                end

                local createElement_2 = React.createElement
                local v9 = Interactable
                local v10 = {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Selectable = a1.props.Selectable,
                }
                local v11 = if not isDisabled then onActivated else nil
                v10[React.Event.Activated] = v11
                v10[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChange
                v10.ref = a1.props.textButtonRef
                local cursor = if not a1.props.cursor then
                    a1_4(CursorKind.RoundedRect)
                else
                    a1.props.cursor
                v10.SelectionImageObject = cursor
                local v12 = {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, innerPadding),
                            HorizontalAlignment = if a1.props.nameOverThumbnail then nil else horizontalAlignment,
                        }
                    ),
                }
                local createElement_4 = React.createElement
                local Frame = if not a1.props.isRoactGamepadEnabled then
                    "Frame"
                else
                    RoactGamepad.Focusable.Frame
                local v13 = {
                    Size = thumbnailFrameSize,
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    NextSelectionLeft = a1.props.NextSelectionLeft,
                    NextSelectionRight = a1.props.NextSelectionRight,
                    NextSelectionUp = a1.props.NextSelectionUp,
                    NextSelectionDown = a1.props.NextSelectionDown,
                    ref = a1.props.thumbnailRef,
                }
                v13[React.Tag] = a1.props[React.Tag]
                local cursor_2 = if not a1.props.cursor then
                    a1_4(CursorKind.RoundedRectNoInset)
                else
                    a1.props.cursor
                v13.SelectionImageObject = cursor_2
                v13.inputBindings = if not a1.props.isRoactGamepadEnabled then nil else inputBindings
                local v14 = {}
                local createElement_5 = React.createElement
                local v15 = {
                    Image = thumbnail,
                    hasRoundedCorners = hasRoundedCorners,
                    cornerRadius = if not a1.props.isCircular then u94 else UDim.new(0.5, 0),
                    isSelected = isSelected,
                    multiSelect = multiSelect,
                    overlayComponents = thumbnailOverlayComponents,
                    imageSize = thumbnailSize,
                    imageColor = thumbnailColor,
                    imageTransparency = thumbnailTransparency,
                    backgroundImage = backgroundImage,
                    scaleType = a1.props.thumbnailScaleType,
                    onThumbnailLoaded = a1.props.onThumbnailLoaded,
                }
                v14.Image = createElement_5(TileThumbnail, v15)
                v14.TileInset = renderTileInset and renderTileInset() or nil
                v14.UIAspectRatioConstraint = if a1.props.thumbnailAspectRatio == nil then
                    nil
                else
                    React.createElement(
                        "UIAspectRatioConstraint",
                        {
                            AspectRatio = a1.props.thumbnailAspectRatio,
                            AspectType = Enum.AspectType.ScaleWithParentSize,
                        }
                    )
                v12.Thumbnail = createElement_4(Frame, v13, v14)
                local createElement_7 = React.createElement
                v14 = {
                    TitleTopPadding = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, titleTopPadding)}
                    ),
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, subtitleTopPadding),
                            HorizontalAlignment = horizontalAlignment,
                        }
                    ),
                    NameOverThumbnailPadding = v8,
                }
                local v16 = false

                if titleTextLineCount > 0 then
                    v16 = false

                    if tileWidth > 0 then
                        v16 = React.createElement(
                            TileName,
                            {
                                LayoutOrder = 1,
                                titleIcon = titleIcon,
                                name = name,
                                nameTextColor = a1.props.nameTextColor,
                                nameTextTransparency = a1.props.nameTextTransparency,
                                hasVerifiedBadge = hasVerifiedBadge,
                                maxHeight = v4,
                                maxWidth = tileWidth,
                                useMaxHeight = useMaxTitleHeight,
                                titleFontStyle = titleFontStyle,
                                richText = titleRichText,
                                horizontalAlignment = horizontalAlignment,
                            }
                        )
                    end
                end

                v14.Name = v16
                v16 = false

                if subtitle ~= "" then
                    v16 = false

                    if subtitle ~= nil then
                        v16 = React.createElement(
                            StyledTextLabel,
                            {
                                layoutOrder = 2,
                                fluidSizing = false,
                                richText = false,
                                lineHeight = 1,
                                size = UDim2.new(0, 0, 0, v6),
                                automaticSize = Enum.AutomaticSize.X,
                                text = subtitle,
                                colorStyle = Theme.TextDefault,
                                fontStyle = subtitleFontStyle,
                                openTypeFeatures = a1.props.openTypeFeatures,
                                textTruncate = Enum.TextTruncate.AtEnd,
                            }
                        )
                    end
                end

                v14.Subtitle = v16
                v12.TitleArea = createElement_7(
                    "Frame",
                    {BackgroundTransparency = 1, LayoutOrder = 2, Size = v3},
                    v14
                )
                v11 = v2

                if v11 then
                    v11 = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 3,
                            Size = UDim2.new(1, 0, 0, v5),
                        },
                        {
                            FooterTopPadding = React.createElement(
                                "UIPadding",
                                {PaddingTop = UDim.new(0, footerTopPadding)}
                            ),
                            Banner = bannerText and React.createElement(
                                TileBanner,
                                {bannerText = bannerText}
                            ),
                            Footer = not bannerText and footer,
                        }
                    )
                end

                v12.FooterContainer = v11

                return createElement_2(v9, v10, v12)
            end)
        end)
    end)
end

local function u279(a1) -- Line: 464; upvalues: useCursor (val), u94 (val), Cryo (val), React (val), u99 (val)
    return React.createElement(
        u99,
        (Cryo.Dictionary.join(
            {cursor = useCursor(u94)},
            a1
        ))
    )
end

return React.forwardRef(function(a1, a2) -- Line: 472; upvalues: React (val), u279 (val), Cryo (val)
    return React.createElement(
        u279,
        Cryo.Dictionary.join(
            a1,
            {thumbnailRef = a2}
        )
    )
end)