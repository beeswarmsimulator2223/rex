-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ExperienceTile.ExperienceTileV3
-- Decompile time: 12.66 ms

local Parent_5 = script.Parent
local Parent = Parent_5.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_3.Core
local Parent_4 = Parent_3.Parent
local Cryo = require(Parent_4.Cryo)
local React = require(Parent_4.React)
local Roact = require(Parent_4.Roact)
local getControlStateColor = require(Parent_3.Utility.getControlStateColor)
local setDefault = require(Parent_3.Utility.setDefault)
local useStyle = require(Core.Style.useStyle)
local Interactable = require(Core.Control.Interactable)
local useControlState = require(Core.Control.useControlState)

require(Parent_2.Style.StyleTypes)
require(Parent_2.Style.Fonts)

local useCursor = require(Parent_2.SelectionCursor.useCursor)
local Constants = require(Parent_5.Constants)
local ExperienceActionRow = require(Parent_5.ExperienceActionRow)
local AspectRatioMode = require(Parent_5.Enum.AspectRatioMode)
local getAspectRatio = require(Parent_5.getAspectRatio)
local VerticalTile = require(Parent.VerticalTile.VerticalTile)
local TileContentPanel = require(Parent.TileContentPanel)
local VerticalTileThumbnail = require(Parent.VerticalTile.VerticalTileThumbnail)

local function renderContentWithPadding(a1, a2, a3, a4)
    -- Line: 82
    -- upvalues: React (val), Cryo (val), Roact (val)
    -- types: a3: table, a4: table
    return React.createElement(
        a1,
        Cryo.Dictionary.join(
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
            a3
        ),
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, a2.Left),
                    PaddingRight = UDim.new(0, a2.Right),
                    PaddingTop = UDim.new(0, a2.Top),
                    PaddingBottom = UDim.new(0, a2.Bottom),
                }
            ),
            Content = Roact.createFragment(a4),
        }
    )
end

local function getFinalAspectRatioMode(a1, a2) -- Line: 106; upvalues: AspectRatioMode (val); types: a2: boolean
    if a1 ~= nil then
        if a2 then
            return AspectRatioMode.Wide
        end

        return a1
    end

    if a2 then
        return AspectRatioMode.Wide
    end

    return AspectRatioMode.Square
end

return function(a1)
    -- Line: 122
    -- upvalues: useStyle (val), setDefault (val), Constants (val), Cryo (val), React (val), AspectRatioMode (val)
    -- upvalues: getAspectRatio (val), renderContentWithPadding (val), VerticalTileThumbnail (val), Roact (val)
    -- upvalues: TileContentPanel (val), ExperienceActionRow (val), useControlState (val), useCursor (val)
    -- upvalues: getControlStateColor (val), Interactable (val), VerticalTile (val)
    -- types: a1: table
    local Color, Transparency
    local u2 = useStyle()
    local u7 = setDefault(a1.footerHeight, Constants.DEFAULT_FOOTER_HEIGHT)
    local v1 = setDefault(a1.isHoverEnabled, false)
    local u15 = setDefault(a1.hasBackground, true)
    local v2 = Cryo.Dictionary.join(
        Constants.getDefaultStyleProps(u2),
        a1.styleProps or {}
    )
    local backgroundColor = v2.backgroundColor
    local border = v2.border
    local dropShadow = v2.dropShadow
    local topContentPadding = v2.topContentPadding
    local bottomContentPadding = v2.bottomContentPadding
    local overlayColors = v2.overlayColors
    local selectionCursorPadding = v2.selectionCursorPadding
    local contentTitlePadding = v2.contentTitlePadding
    local contentTitleFont = v2.contentTitleFont
    local u44 = setDefault(a1.contentTextLineCount, Constants.DEFAULT_TEXT_LINE_COUNT)
    local useCallback = React.useCallback
    local v3 = {
        a1.renderTopContentOverlay,
        a1.wideThumbnail,
        a1.thumbnail,
        a1.thumbnailAspectRatioOverride,
        topContentPadding,
        border,
        u15,
    }
    local v4 = useCallback(
        function(a1_2)
            -- Line: 140
            -- upvalues: u2 (val), a1 (val), AspectRatioMode (upval), getAspectRatio (upval)
            -- upvalues: renderContentWithPadding (upval), topContentPadding (val), React (upval)
            -- upvalues: VerticalTileThumbnail (upval), border (val), u15 (val), Roact (upval)
            -- types: a1_2: boolean
            local v1 = a1_2 and not u2.Settings.ReducedMotion
            local thumbnailAspectRatioOverride = a1.thumbnailAspectRatioOverride
            local Wide = if thumbnailAspectRatioOverride == nil then
                if not v1 then AspectRatioMode.Square else AspectRatioMode.Wide
            else
                if not v1 then thumbnailAspectRatioOverride else AspectRatioMode.Wide
            local v2 = getAspectRatio(Wide)

            return renderContentWithPadding(
                "Frame",
                topContentPadding,
                {
                    ZIndex = 3,
                    Size = UDim2.new(1, 0, v2, 0),
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                },
                {
                    Thumbnail = React.createElement(
                        VerticalTileThumbnail,
                        {
                            isTopRounded = true,
                            aspectRatio = v2,
                            border = border,
                            isBottomRounded = not u15,
                            thumbnail = if Wide ~= AspectRatioMode.Wide then
                                a1.thumbnail
                            else
                                a1.wideThumbnail,
                        }
                    ),
                    TopContentOverlay = if a1.renderTopContentOverlay == nil then
                        nil
                    else
                        Roact.createFragment((a1.renderTopContentOverlay(v1, border))),
                }
            )
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {
        a1.experienceName,
        a1.renderBottomContent,
        a1.footer,
        u44,
        contentTitlePadding,
        bottomContentPadding,
        u7,
        contentTitleFont,
        border,
        u2,
    }
    local v6 = useCallback_2(
        function(a1_2)
            -- Line: 174
            -- upvalues: u44 (val), contentTitleFont (val), u2 (val), contentTitlePadding (val), u7 (val)
            -- upvalues: bottomContentPadding (val), a1 (val), renderContentWithPadding (upval), border (val)
            -- upvalues: React (upval), TileContentPanel (upval)
            -- types: a1_2: boolean
            local v1 = math.floor(u44 * contentTitleFont.RelativeSize * u2.Font.BaseSize + contentTitlePadding)
                + u7
                + bottomContentPadding.Top
                + bottomContentPadding.Bottom

            if a1.renderBottomContent ~= nil then
                return renderContentWithPadding(
                    "Frame",
                    bottomContentPadding,
                    {Size = UDim2.new(1, 0, 0, v1)},
                    {BottomContent = a1.renderBottomContent(a1_2, border)}
                )
            end

            return React.createElement(
                TileContentPanel,
                {
                    hasSidePadding = true,
                    contentTitle = a1.experienceName,
                    panelHeight = UDim.new(0, v1),
                    outerPadding = bottomContentPadding,
                    footerHeight = UDim.new(0, u7),
                    textLineCount = u44,
                    titleFont = contentTitleFont,
                    titlePadding = contentTitlePadding,
                    contentFooter = if not a1_2 then nil else a1.footer,
                }
            )
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v7 = {
        a1.footer,
        a1.actionRowProps,
        a1.renderBottomContent,
        a1.renderActionRow,
        bottomContentPadding,
        u7,
    }
    v3 = useCallback_3(
        function(a1_2)
            -- Line: 213
            -- upvalues: a1 (val), React (upval), ExperienceActionRow (upval), u7 (val), bottomContentPadding (val)
            -- upvalues: renderContentWithPadding (upval)
            -- types: a1_2: boolean?
            if a1.renderBottomContent ~= nil then
                return nil
            end

            if not a1_2 then
                return renderContentWithPadding(
                    "Frame",
                    bottomContentPadding,
                    {
                        Size = UDim2.new(1, 0, 0, u7 + bottomContentPadding.Top + bottomContentPadding.Bottom),
                        Position = UDim2.new(0, 0, 1, 0),
                        AnchorPoint = Vector2.new(0, 1),
                    },
                    {
                        FooterContent = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, 0, 0, 0),
                                Position = UDim2.new(0, 0, 1, 0),
                                AnchorPoint = Vector2.new(0, 1),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            },
                            {Footer = a1.footer}
                        ),
                    }
                )
            end

            if a1.renderActionRow ~= nil then
                return a1.renderActionRow()
            end

            return React.createElement(ExperienceActionRow, a1.actionRowProps)
        end,
        v7
    )
    v5, v7 = useControlState()
    local v8 = useCursor(border.CornerRadius)
    local v9 = getControlStateColor(v5, overlayColors)

    if v9 == nil then
        Color = nil
        Transparency = 1
    else
        Color = v9.Color
        Transparency = v9.Transparency
    end

    local v10 = renderContentWithPadding
    local v11 = {
        Size = UDim2.new(1, 0, 1, 0),
        SelectionImageObject = v8,
        onStateChanged = v7,
        isDisabled = a1.isDisabled,
    }
    v11[React.Event.Activated] = a1.onActivated
    v11[React.Event.SelectionGained] = a1.onSelectionGained
    v11[React.Event.SelectionLost] = a1.onSelectionLost

    return v10(
        Interactable,
        selectionCursorPadding,
        v11,
        {
            VerticalTile = React.createElement(
                VerticalTile,
                {
                    isOverlayVisible = false,
                    isActive = false,
                    reservedBottomHeight = 0,
                    hasBackground = u15,
                    hasOutline = setDefault(a1.hasOutline, true),
                    isHoverEnabled = v1,
                    hoverDelay = a1.hoverDelay,
                    onHoverChanged = a1.onHoverChanged,
                    renderTopContent = v4,
                    renderBottomContent = v6,
                    renderFooterRow = v3,
                    backgroundColor = backgroundColor,
                    border = border,
                    dropShadow = dropShadow,
                }
            ),
            OverlayColor = React.createElement(
                "Frame",
                {
                    ZIndex = 10,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color,
                    BackgroundTransparency = Transparency,
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = border.CornerRadius}
                    ),
                }
            ),
        }
    )
end