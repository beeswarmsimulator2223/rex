-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Bar.HeaderBar
-- Decompile time: 17.10 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)

require(Parent.Style.StyleTypes)
require(Parent.Style.Fonts)

local useStyle = require(Parent_2.Core.Style.useStyle)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local ThreeSectionBar = require(Parent_2.Core.Bar.ThreeSectionBar)
local u40 = {
    barHeight = 48,
    title = "",
    isTitleCentered = true,
    isSecondary = false,
    isOnMedia = false,
    hasDivider = false,
}

local function useHeaderBarStyle(a1, a2) -- Line: 92; upvalues: React (val); types: a1: table
    local Tokens = a2.Tokens
    local Theme = a2.Theme
    local backgroundStyle = a1.backgroundStyle
    local backgroundTransparency = a1.backgroundTransparency
    local isOnMedia = a1.isOnMedia
    local v1 = {isOnMedia, backgroundStyle, backgroundTransparency, Theme}
    local v2 = React.useMemo(
        function()
            -- Line: 99
            -- upvalues: isOnMedia (val), backgroundStyle (val), Theme (val), backgroundTransparency (val)
            if isOnMedia then
                return {}
            end

            local v1 = backgroundStyle
                or {
                    Color3 = Theme.BackgroundDefault.Color,
                    Transparency = Theme.BackgroundDefault.Transparency,
                }

            if backgroundTransparency then
                v1.Transparency = backgroundTransparency
            end

            return v1
        end,
        v1
    )
    local paddingTop = a1.paddingTop
    local paddingRight = a1.paddingRight
    local paddingBottom = a1.paddingBottom
    local paddingLeft = a1.paddingLeft
    local margin = a1.margin
    local v3 = {paddingTop, paddingRight, paddingBottom, paddingLeft, margin, Tokens}

    return {
        BackgroundStyle = v2,
        Padding = React.useMemo(
            function()
                -- Line: 123
                -- upvalues: paddingTop (val), Tokens (val), paddingRight (val), paddingBottom (val), paddingLeft (val)
                -- upvalues: margin (val)
                local v1 = {
                    Top = paddingTop or UDim.new(0, Tokens.Size.Size_200),
                    Right = paddingRight or UDim.new(0, Tokens.Size.Size_500),
                    Bottom = paddingBottom or UDim.new(0, Tokens.Size.Size_200),
                    Left = paddingLeft or UDim.new(0, Tokens.Size.Size_500),
                }

                if margin then
                    v1.Left = UDim.new(0, margin)
                    v1.Right = UDim.new(0, margin)
                end

                return v1
            end,
            v3
        ),
    }
end

local function useRenderLeft(a1, a2)
    -- Line: 144
    -- upvalues: React (val), Cryo (val), GenericTextLabel (val)
    -- types: a1: table
    return React.useMemo(
        function() -- Line: 145; upvalues: a1 (val), React (upval), a2 (val), Cryo (upval), GenericTextLabel (upval)
            local title = a1.title
            local renderLeft = a1.renderLeft
            local isTitleCentered = a1.isTitleCentered
            local isSecondary = a1.isSecondary
            local shouldHideSecondaryLeftItem = a1.shouldHideSecondaryLeftItem
            local v1 = true

            if renderLeft ~= nil then
                v1 = renderLeft == React.None
            end

            local Tokens = a2.Tokens
            local renderLeft_2 = a1.renderLeft

            if v1 and 0 < (string.len(title)) then
                return function(a1)
                    -- Line: 156
                    -- upvalues: Cryo (upval), React (upval), Tokens (val), GenericTextLabel (upval), title (val)
                    return React.createElement(
                        React.Fragment,
                        nil,
                        {
                            Text = React.createElement(
                                GenericTextLabel,
                                {
                                    fluidSizing = true,
                                    Text = title,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    fontStyle = Tokens.Typography.HeadingLarge,
                                    colorStyle = Tokens.Color.Content.Emphasis,
                                },
                                (Cryo.Dictionary.join(
                                    a1.children,
                                    {
                                        TextPadding = React.createElement(
                                            "UIPadding",
                                            {
                                                PaddingTop = UDim.new(0, Tokens.Size.Size_50),
                                                PaddingBottom = UDim.new(0, Tokens.Size.Size_50),
                                            }
                                        ),
                                    }
                                ))
                            ),
                        }
                    )
                end
            end

            if isSecondary and not shouldHideSecondaryLeftItem and 0 < (string.len(title)) then
                local Theme = a2.Theme
                local Font = a2.Font
                local Header2 = Font.Header2
                local u42 = Header2.RelativeSize * Font.BaseSize

                return function()
                    -- Line: 181
                    -- upvalues: React (upval), u42 (val), renderLeft (val), Theme (val), GenericTextLabel (upval)
                    -- upvalues: title (val), Header2 (val)
                    return React.createElement(
                        React.Fragment,
                        nil,
                        {
                            Text = React.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, u42),
                                },
                                {
                                    Layout = React.createElement(
                                        "UIListLayout",
                                        {
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            FillDirection = Enum.FillDirection.Horizontal,
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            Padding = UDim.new(0, 12),
                                        }
                                    ),
                                    Left = React.createElement(
                                        "Frame",
                                        {
                                            LayoutOrder = 1,
                                            Selectable = false,
                                            BorderSizePixel = 0,
                                            BackgroundTransparency = 1,
                                            Size = UDim2.fromOffset(0, 0),
                                            AutomaticSize = Enum.AutomaticSize.XY,
                                        },
                                        {
                                            LeftContent = if not renderLeft then nil else renderLeft(),
                                        }
                                    ),
                                    Divider = React.createElement(
                                        "Frame",
                                        {
                                            LayoutOrder = 2,
                                            Selectable = false,
                                            BorderSizePixel = 0,
                                            BackgroundColor3 = Theme.Divider.Color,
                                            BackgroundTransparency = Theme.Divider.Transparency,
                                            Size = UDim2.new(0, 1, 1, 0),
                                        }
                                    ),
                                    TextLabel = React.createElement(
                                        GenericTextLabel,
                                        {
                                            LayoutOrder = 3,
                                            Selectable = false,
                                            ClipsDescendants = true,
                                            TextWrapped = false,
                                            Text = title,
                                            TextTruncate = Enum.TextTruncate.AtEnd,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                            fontStyle = Header2,
                                            colorStyle = Theme.TextEmphasis,
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end
            end

            if not isSecondary and not isTitleCentered then
                local HeadingSmall = Tokens.Typography.HeadingSmall
                local FontSize = HeadingSmall.FontSize

                function renderLeft_2()
                    -- Line: 230
                    -- upvalues: React (upval), FontSize (val), Tokens (val), renderLeft (val), GenericTextLabel (upval)
                    -- upvalues: title (val), HeadingSmall (val)
                    return React.createElement(
                        React.Fragment,
                        nil,
                        {
                            LeftFrame = React.createElement(
                                "Frame",
                                {
                                    Selectable = false,
                                    BorderSizePixel = 0,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, FontSize),
                                },
                                {
                                    Layout = React.createElement(
                                        "UIListLayout",
                                        {
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            FillDirection = Enum.FillDirection.Horizontal,
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            Padding = UDim.new(0, Tokens.Size.Size_300),
                                        }
                                    ),
                                    Left = React.createElement(
                                        "Frame",
                                        {
                                            LayoutOrder = 1,
                                            Selectable = false,
                                            BorderSizePixel = 0,
                                            BackgroundTransparency = 1,
                                            Size = UDim2.fromOffset(0, 0),
                                            AutomaticSize = Enum.AutomaticSize.XY,
                                        },
                                        {
                                            LeftContent = if not renderLeft then nil else renderLeft(),
                                        }
                                    ),
                                    TextLabel = React.createElement(
                                        GenericTextLabel,
                                        {
                                            LayoutOrder = 2,
                                            Selectable = false,
                                            ClipsDescendants = true,
                                            TextWrapped = false,
                                            Text = title,
                                            TextTruncate = Enum.TextTruncate.AtEnd,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                            fontStyle = HeadingSmall,
                                            colorStyle = Tokens.Color.Content.Emphasis,
                                        },
                                        {
                                            TextPadding = React.createElement(
                                                "UIPadding",
                                                {PaddingTop = UDim.new(0, Tokens.Size.Size_50), PaddingBottom = UDim.new(0, Tokens.Size.Size_50)}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end
            end

            return renderLeft_2
        end,
        {
            a1.title,
            a1.isTitleCentered,
            a1.renderLeft,
            a1.isSecondary,
            a1.shouldHideSecondaryLeftItem,
            a2,
        }
    )
end

return function(a1)
    -- Line: 286
    -- upvalues: Cryo (val), u40 (val), useStyle (val), React (val), useRenderLeft (val), GenericTextLabel (val)
    -- upvalues: GetTextSize (val), useHeaderBarStyle (val), ThreeSectionBar (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u40, a1)
    local v2 = useStyle()
    local Tokens = v2.Tokens
    local title = v1.title
    local renderCenter = v1.renderCenter
    local renderRight = v1.renderRight
    local isTitleCentered = v1.isTitleCentered
    local isSecondary = v1.isSecondary
    local onHeaderActivated = v1.onHeaderActivated
    local contentPaddingRight = v1.contentPaddingRight
    local automaticHeight = v1.automaticHeight
    local isOnMedia = v1.isOnMedia
    local zIndex = v1.zIndex
    local hasDivider = v1.hasDivider
    local u27 = true

    if v1.renderLeft ~= nil then
        u27 = v1.renderLeft == React.None
    end

    local u33 = useRenderLeft(v1, v2)
    local v3 = {renderCenter, u27, isSecondary, isTitleCentered, Tokens, title}
    local v4 = React.useMemo(
        function()
            -- Line: 306
            -- upvalues: renderCenter (val), u27 (val), isSecondary (val), isTitleCentered (val), Tokens (val)
            -- upvalues: React (upval), GenericTextLabel (upval), title (val)
            local v1 = renderCenter

            if not v1 and not u27 and not isSecondary and isTitleCentered then
                local HeadingSmall = Tokens.Typography.HeadingSmall
                local FontSize = HeadingSmall.FontSize

                function v1()
                    -- Line: 313
                    -- upvalues: React (upval), GenericTextLabel (upval), FontSize (val), title (upval)
                    -- upvalues: HeadingSmall (val), Tokens (upval)
                    return React.createElement(
                        GenericTextLabel,
                        {
                            Selectable = false,
                            ClipsDescendants = true,
                            TextWrapped = false,
                            Size = UDim2.new(1, 0, 0, FontSize),
                            Text = title,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            fontStyle = HeadingSmall,
                            colorStyle = Tokens.Color.Content.Emphasis,
                        },
                        {
                            TextPadding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, Tokens.Size.Size_50),
                                    PaddingBottom = UDim.new(0, Tokens.Size.Size_50),
                                }
                            ),
                        }
                    )
                end
            end

            return v1
        end,
        v3
    )
    local v5 = {title, isTitleCentered, u27, u33, renderCenter, renderRight, isSecondary, Tokens}
    local v6 = React.useMemo(
        function()
            -- Line: 334
            -- upvalues: u33 (val), renderCenter (val), renderRight (val), u27 (val), isSecondary (val)
            -- upvalues: isTitleCentered (val), Tokens (val), GetTextSize (upval), title (val)
            if u33 and renderCenter and renderRight then
                return 0
            end

            if not renderCenter and not u27 and not isSecondary and isTitleCentered then
                local HeadingSmall = Tokens.Typography.HeadingSmall
                local FontSize = HeadingSmall.FontSize

                return GetTextSize(title, FontSize, HeadingSmall.Font, Vector2.new((1 / 0), (1 / 0))).X
            end

            return (1 / 0)
        end,
        v5
    )
    local v7 = {contentPaddingRight, u27, Tokens}
    v3 = React.useMemo(
        function() -- Line: 351; upvalues: contentPaddingRight (val), u27 (val), Tokens (val)
            if contentPaddingRight then
                return contentPaddingRight
            end

            if u27 then
                return UDim.new(0, 0)
            end

            return UDim.new(0, Tokens.Size.Size_600)
        end,
        v7
    )
    v5 = useHeaderBarStyle(v1, v2)
    local BackgroundStyle = v5.BackgroundStyle
    local Padding = v5.Padding

    return React.createElement(
        "Frame",
        {
            Selectable = false,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, if not isOnMedia then v1.barHeight else v1.barHeight + Tokens.Size.Size_1000),
            BackgroundColor3 = BackgroundStyle.Color3,
            BackgroundTransparency = BackgroundStyle.Transparency,
            AutomaticSize = if not automaticHeight then nil else Enum.AutomaticSize.Y,
            ZIndex = zIndex,
        },
        {
            Gradient = if not isOnMedia then
                nil
            else
                React.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
                            (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.7),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            OnMediaExtendedHeight = if not isOnMedia then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {PaddingBottom = UDim.new(0, Tokens.Size.Size_1000)}
                ),
            Bar = React.createElement(
                "Frame",
                {
                    Selectable = false,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = Padding.Top,
                            PaddingRight = Padding.Right,
                            PaddingBottom = Padding.Bottom,
                            PaddingLeft = Padding.Left,
                        }
                    ),
                    ThreeSectionBar = React.createElement(
                        ThreeSectionBar,
                        {
                            BackgroundTransparency = 1,
                            barHeight = if not automaticHeight then
                                math.max(0, v1.barHeight - Padding.Top.Offset - Padding.Bottom.Offset)
                            else
                                0,
                            automaticHeight = automaticHeight,
                            renderLeft = u33,
                            renderCenter = v4,
                            renderRight = renderRight,
                            estimatedCenterWidth = v6,
                            sectionSpacing = Tokens.Size.Size_300,
                            contentPaddingRight = v3,
                        }
                    ),
                }
            ),
            HeaderClickArea = if not onHeaderActivated then
                nil
            else
                React.createElement(
                    "TextButton",
                    {
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Text = "",
                        Size = UDim2.fromScale(1, 1),
                        Selectable = false,
                        [React.Event.Activated] = onHeaderActivated,
                        ["ZIndex"] = 0,
                    }
                ),
            BottomDivider = if not hasDivider then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        Selectable = false,
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        Size = UDim2.new(1, 0, 0, Tokens.Stroke.Standard),
                        Position = UDim2.new(0, 0, 1, -Tokens.Stroke.Standard),
                        BackgroundColor3 = Tokens.Color.Stroke.Emphasis.Color3,
                        BackgroundTransparency = Tokens.Color.Stroke.Emphasis.Transparency,
                    }
                ),
        }
    )
end