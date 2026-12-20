-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ExperienceTileMetadata.CoPlayFooter
-- Decompile time: 21.33 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local UIBloxConfig = require(Parent.UIBloxConfig)
local Cryo = require(Parent_2.Cryo)
local React = require(Parent_2.React)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local Label = require(Parent.Core.ImageSet.ImageSetComponent).Label
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local useStyle = require(Parent.Core.Style.useStyle)

require(Parent.App.Style.StyleTypes)
require(Parent.App.Style.Fonts)

local u47 = {faceGroupCount = 3, maxBadgeDisplayNumber = 99, showEmphasisBorder = false}
u47.size = UDim2.fromScale(1, 1)
u47.styleProps = {}
local u53 = {
    containerGap = 6,
    faceGroupGap = -9,
    faceBorderWidth = 3,
    faceBorderRadius = 50,
    faceWidth = 24,
    faceHeight = 24,
    badgeBorderWidth = 3,
    badgeBorderRadius = 50,
    badgeSpacingLeading = 9,
    badgeSpacingTrailing = 9,
    badgeHeight = 24,
}

local function getAvatarImage(a1) -- Line: 138; types: a1: string
    return string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150", (tostring(a1)))
end

local function renderCornerStroke(a1) -- Line: 142; upvalues: React (val); types: a1: table
    return React.createElement(
        React.Fragment,
        nil,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.borderRadius)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = a1.borderColor.Color,
                    Transparency = a1.borderColor.Transparency,
                    Thickness = a1.borderWidth,
                }
            ),
        }
    )
end

local function renderEmphasisBorder(a1, a2, a3, a4)
    -- Line: 156
    -- upvalues: React (val), renderCornerStroke (val)
    -- types: a1: number, a2: table, a4: number?
    local Theme = a3.Theme
    local v1 = a1 - 1
    local v2 = (1 - a1) / 2

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, v2, 0, v2),
            Size = UDim2.new(1, v1, 1, v1),
            ZIndex = a4,
        },
        {
            renderCornerStroke({
                borderWidth = 1,
                borderColor = Theme.ContextualPrimaryDefault,
                borderRadius = a2.badgeBorderRadius,
            }),
        }
    )
end

local function renderBadge(a1, a2, a3)
    -- Line: 179
    -- upvalues: React (val), renderCornerStroke (val), normalizeFontFace (val), renderEmphasisBorder (val)
    -- types: a1: table, a2: table
    local v1 = if not (a1.maxDisplayNumber < a1.usersCount) then
        tostring(a1.usersCount)
    else
        (tostring(a1.maxDisplayNumber)) .. "+"
    local Theme = a3.Theme
    local Font = a3.Font
    local badgeBackgroundColor = a2.badgeBackgroundColor or Theme.BackgroundUIDefault
    local badgeBorderWidth = a2.badgeBorderWidth
    local badgeBorderColor = a2.badgeBorderColor or a3.Theme.BackgroundDefault
    local badgeBorderRadius = a2.badgeBorderRadius
    local badgeSpacingLeading = a2.badgeSpacingLeading
    local badgeSpacingTrailing = a2.badgeSpacingTrailing
    local badgeHeight = a2.badgeHeight
    local badgeContentColor = a2.badgeContentColor or Theme.TextMuted

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.ZIndex,
            Size = UDim2.fromOffset(0, badgeHeight),
            BackgroundColor3 = badgeBackgroundColor.Color,
            AutomaticSize = Enum.AutomaticSize.X,
        },
        {
            BadgeContainer = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = a1.layoutOrder,
                    ZIndex = a1.ZIndex,
                    Size = UDim2.fromOffset(0, badgeHeight),
                    BackgroundColor3 = badgeBackgroundColor.Color,
                    BackgroundTransparency = badgeBackgroundColor.Transparency,
                    AutomaticSize = Enum.AutomaticSize.X,
                },
                {
                    renderCornerStroke({
                        borderWidth = badgeBorderWidth,
                        borderColor = badgeBorderColor,
                        borderRadius = badgeBorderRadius,
                    }),
                    SizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MinSize = Vector2.new(badgeHeight, 0)}
                    ),
                    Content = React.createElement(
                        "TextLabel",
                        {
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            Text = v1,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            FontFace = normalizeFontFace(Font.CaptionHeader.Font),
                            TextSize = Font.BaseSize * Font.CaptionHeader.RelativeSize,
                            TextColor3 = badgeContentColor.Color,
                            TextTransparency = badgeContentColor.Transparency,
                            AutomaticSize = Enum.AutomaticSize.X,
                            ZIndex = a1.ZIndex + 1,
                        },
                        {
                            Padding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingLeft = UDim.new(0, badgeSpacingLeading),
                                    PaddingRight = UDim.new(0, badgeSpacingTrailing),
                                }
                            ),
                        }
                    ),
                }
            ),
            emphasisBorder = if not a1.showEmphasisBorder then
                nil
            else
                renderEmphasisBorder(badgeBorderWidth, a2, a3, a1.ZIndex + 1),
        }
    )
end

local function renderFaceImage(a1, a2, a3)
    -- Line: 253
    -- upvalues: React (val), Label (val), renderCornerStroke (val), renderEmphasisBorder (val)
    -- types: a1: table, a2: table
    local faceBackgroundColor = a2.faceBackgroundColor or a3.Theme.TextDefault
    local faceBorderWidth = a2.faceBorderWidth

    return React.createElement(
        Label,
        {
            BorderSizePixel = 0,
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.ZIndex,
            Size = UDim2.fromOffset(a2.faceWidth, a2.faceHeight),
            Image = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150", (tostring(a1.user))),
            BackgroundColor3 = faceBackgroundColor.Color,
            BackgroundTransparency = faceBackgroundColor.Transparency,
        },
        {
            renderCornerStroke({
                borderWidth = faceBorderWidth,
                borderColor = a2.faceBorderColor or a3.Theme.BackgroundDefault,
                borderRadius = a2.faceBorderRadius,
            }),
            emphasisBorder = if not a1.showEmphasisBorder then
                nil
            else
                renderEmphasisBorder(faceBorderWidth, a2, a3, a1.ZIndex + 1),
        }
    )
end

local function renderFaces(a1, a2, a3, a4, a5, a6)
    -- Line: 280
    -- upvalues: React (val), renderBadge (val), renderFaceImage (val)
    -- types: a1: table, a2: table, a4: number, a5: boolean, a6: number
    local v1
    local users = a1.users
    local faceGroupGap = a2.faceGroupGap
    local badgeBorderWidth = a2.badgeBorderWidth
    local faceBorderWidth = a2.faceBorderWidth
    local v2 = math.max(badgeBorderWidth, faceBorderWidth)
    local v3 = {
        ListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, faceGroupGap),
            }
        ),
    }
    v3.Padding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, badgeBorderWidth),
            PaddingTop = UDim.new(0, v2),
            PaddingRight = UDim.new(0, faceBorderWidth),
            PaddingBottom = UDim.new(0, v2),
        }
    )
    v3.Badge = if not a5 then
        nil
    else
        renderBadge(
            {
                layoutOrder = 0,
                usersCount = #users,
                ZIndex = a4 + 1,
                maxDisplayNumber = a1.maxBadgeDisplayNumber,
                showEmphasisBorder = a1.showEmphasisBorder,
            },
            a2,
            a3
        )

    for i = 1, (math.min(a6, #users)) do
        v1 = "Face_" .. i
        v3[v1] = (renderFaceImage(
            {
                user = users[i],
                layoutOrder = i,
                ZIndex = a4 - i,
                showEmphasisBorder = a1.showEmphasisBorder,
            },
            a2,
            a3
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        v3
    )
end

return function(a1)
    -- Line: 334
    -- upvalues: Cryo (val), u47 (val), UIBloxConfig (val), useStyle (val), React (val), u53 (val), renderFaces (val)
    -- upvalues: GenericTextLabel (val)
    -- types: a1: table
    local containerGap, createElement, createElement_3, createElement_4, createElement_5, faceGroupCount, fontStyle,
        labelContentColor, u22, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = Cryo.Dictionary.join(u47, a1)

    if UIBloxConfig.fixCoplayFooterConditionalHooks then
        v8 = useStyle()
        v10, u22 = React.useBinding(Vector2.new(0, 0))
        v11 = Cryo.Dictionary.join(u53, v14.styleProps)
        v12 = nil

        if UIBloxConfig.fixCoplayFooterConditionalHooks then
            v13 = {u22}
            v12 = React.useCallback(
                function(a1) -- Line: 348; upvalues: u22 (val)
                    u22(a1.AbsoluteSize)
                end,
                v13
            )

            if v14.users and #v14.users ~= 0 then
                containerGap = v11.containerGap
                labelContentColor = v11.labelContentColor or v8.Theme.TextMuted
                faceGroupCount = v14.faceGroupCount
                v2 = #v14.users

                if not (faceGroupCount + 1 < v2) then
                    faceGroupCount = faceGroupCount + 1
                end

                if not UIBloxConfig.fixCoplayFooterConditionalHooks then
                    v3 = {u22}
                    v12 = React.useCallback(
                        function(a1) -- Line: 369; upvalues: u22 (val)
                            u22(a1.AbsoluteSize)
                        end,
                        v3
                    )
                end

                createElement = React.createElement
                v3 = {BackgroundTransparency = 1, BorderSizePixel = 0}
                v3.Size = v14.size
                v3.Position = v14.position
                v3.AnchorPoint = v14.anchorPoint
                v3.LayoutOrder = v14.layoutOrder
                v4 = {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, containerGap),
                        }
                    ),
                }
                createElement_3 = React.createElement
                v6 = {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    [React.Change.AbsoluteSize] = v12,
                }
                v7 = {
                    Faces = renderFaces(v14, v11, v8, faceGroupCount + 1, v1, faceGroupCount),
                }
                v4.FacesFrame = createElement_3("Frame", v6, v7)

                if not v14.labelText then
                    v5 = nil
                else
                    createElement_4 = React.createElement
                    v6 = {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = v10:map(function(a1) -- Line: 399; upvalues: containerGap (val); types: a1: userdata
                            return UDim2.new(1, -a1.X - containerGap, 1, 0)
                        end),
                    }
                    v7 = {}
                    createElement_5 = React.createElement
                    v9 = {
                        TextWrapped = false,
                        Size = UDim2.fromScale(1, 1),
                        Text = v14.labelText,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                    fontStyle = v11.fontStyle or v8.Font.CaptionBody
                    v9.fontStyle = fontStyle
                    v9.colorStyle = labelContentColor
                    v7.Label = createElement_5(GenericTextLabel, v9)
                    v5 = createElement_4("Frame", v6, v7)
                end

                v4.LabelFrame = v5

                return createElement("Frame", v3, v4)
            end

            return nil
        end

        containerGap = v11.containerGap
        labelContentColor = v11.labelContentColor or v8.Theme.TextMuted
        faceGroupCount = v14.faceGroupCount
        v2 = #v14.users

        if not (faceGroupCount + 1 < v2) then
            faceGroupCount = faceGroupCount + 1
        end

        if not UIBloxConfig.fixCoplayFooterConditionalHooks then
            v3 = {u22}
            v12 = React.useCallback(
                function(a1) -- Line: 369; upvalues: u22 (val)
                    u22(a1.AbsoluteSize)
                end,
                v3
            )
        end

        createElement = React.createElement
        v3 = {BackgroundTransparency = 1, BorderSizePixel = 0}
        v3.Size = v14.size
        v3.Position = v14.position
        v3.AnchorPoint = v14.anchorPoint
        v3.LayoutOrder = v14.layoutOrder
        v4 = {}
        v4.ListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, containerGap),
            }
        )
        createElement_3 = React.createElement
        v6 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
            [React.Change.AbsoluteSize] = v12,
        }
        v7 = {Faces = renderFaces(v14, v11, v8, faceGroupCount + 1, v1, faceGroupCount)}
        v4.FacesFrame = createElement_3("Frame", v6, v7)

        if not v14.labelText then
            v5 = nil
        else
            createElement_4 = React.createElement
            v6 = {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = v10:map(function(a1) -- Line: 399; upvalues: containerGap (val); types: a1: userdata
                    return UDim2.new(1, -a1.X - containerGap, 1, 0)
                end),
            }
            v7 = {}
            createElement_5 = React.createElement
            v9 = {
                TextWrapped = false,
                Size = UDim2.fromScale(1, 1),
                Text = v14.labelText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            fontStyle = v11.fontStyle or v8.Font.CaptionBody
            v9.fontStyle = fontStyle
            v9.colorStyle = labelContentColor
            v7.Label = createElement_5(GenericTextLabel, v9)
            v5 = createElement_4("Frame", v6, v7)
        end

        v4.LabelFrame = v5

        return createElement("Frame", v3, v4)
    end

    if v14.users and #v14.users ~= 0 then
        v8 = useStyle()
        v10, u22 = React.useBinding(Vector2.new(0, 0))
        v11 = Cryo.Dictionary.join(u53, v14.styleProps)
        v12 = nil

        if not UIBloxConfig.fixCoplayFooterConditionalHooks then
            containerGap = v11.containerGap
            labelContentColor = v11.labelContentColor or v8.Theme.TextMuted
            faceGroupCount = v14.faceGroupCount
            v2 = #v14.users

            if not (faceGroupCount + 1 < v2) then
                faceGroupCount = faceGroupCount + 1
            end

            if not UIBloxConfig.fixCoplayFooterConditionalHooks then
                v3 = {u22}
                v12 = React.useCallback(
                    function(a1) -- Line: 369; upvalues: u22 (val)
                        u22(a1.AbsoluteSize)
                    end,
                    v3
                )
            end

            createElement = React.createElement
            v3 = {BackgroundTransparency = 1, BorderSizePixel = 0}
            v3.Size = v14.size
            v3.Position = v14.position
            v3.AnchorPoint = v14.anchorPoint
            v3.LayoutOrder = v14.layoutOrder
            v4 = {
                ListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, containerGap),
                    }
                ),
            }
            createElement_3 = React.createElement
            v6 = {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
                [React.Change.AbsoluteSize] = v12,
            }
            v7 = {
                Faces = renderFaces(v14, v11, v8, faceGroupCount + 1, v1, faceGroupCount),
            }
            v4.FacesFrame = createElement_3("Frame", v6, v7)

            if not v14.labelText then
                v5 = nil
            else
                createElement_4 = React.createElement
                v6 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = v10:map(function(a1) -- Line: 399; upvalues: containerGap (val); types: a1: userdata
                        return UDim2.new(1, -a1.X - containerGap, 1, 0)
                    end),
                }
                v7 = {}
                createElement_5 = React.createElement
                v9 = {
                    TextWrapped = false,
                    Size = UDim2.fromScale(1, 1),
                    Text = v14.labelText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
                fontStyle = v11.fontStyle or v8.Font.CaptionBody
                v9.fontStyle = fontStyle
                v9.colorStyle = labelContentColor
                v7.Label = createElement_5(GenericTextLabel, v9)
                v5 = createElement_4("Frame", v6, v7)
            end

            v4.LabelFrame = v5

            return createElement("Frame", v3, v4)
        end

        v13 = {u22}
        v12 = React.useCallback(
            function(a1) -- Line: 348; upvalues: u22 (val)
                u22(a1.AbsoluteSize)
            end,
            v13
        )

        if v14.users and #v14.users ~= 0 then
            containerGap = v11.containerGap
            labelContentColor = v11.labelContentColor or v8.Theme.TextMuted
            faceGroupCount = v14.faceGroupCount
            v2 = #v14.users

            if not (faceGroupCount + 1 < v2) then
                faceGroupCount = faceGroupCount + 1
            end

            if not UIBloxConfig.fixCoplayFooterConditionalHooks then
                v3 = {u22}
                v12 = React.useCallback(
                    function(a1) -- Line: 369; upvalues: u22 (val)
                        u22(a1.AbsoluteSize)
                    end,
                    v3
                )
            end

            createElement = React.createElement
            v3 = {BackgroundTransparency = 1, BorderSizePixel = 0}
            v3.Size = v14.size
            v3.Position = v14.position
            v3.AnchorPoint = v14.anchorPoint
            v3.LayoutOrder = v14.layoutOrder
            v4 = {
                ListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, containerGap),
                    }
                ),
            }
            createElement_3 = React.createElement
            v6 = {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
                [React.Change.AbsoluteSize] = v12,
            }
            v7 = {
                Faces = renderFaces(v14, v11, v8, faceGroupCount + 1, v1, faceGroupCount),
            }
            v4.FacesFrame = createElement_3("Frame", v6, v7)

            if not v14.labelText then
                v5 = nil
            else
                createElement_4 = React.createElement
                v6 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = v10:map(function(a1) -- Line: 399; upvalues: containerGap (val); types: a1: userdata
                        return UDim2.new(1, -a1.X - containerGap, 1, 0)
                    end),
                }
                v7 = {}
                createElement_5 = React.createElement
                v9 = {
                    TextWrapped = false,
                    Size = UDim2.fromScale(1, 1),
                    Text = v14.labelText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
                fontStyle = v11.fontStyle or v8.Font.CaptionBody
                v9.fontStyle = fontStyle
                v9.colorStyle = labelContentColor
                v7.Label = createElement_5(GenericTextLabel, v9)
                v5 = createElement_4("Frame", v6, v7)
            end

            v4.LabelFrame = v5

            return createElement("Frame", v3, v4)
        end

        return nil
    end

    return nil
end