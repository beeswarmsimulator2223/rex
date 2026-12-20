-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionHeader
-- Decompile time: 13.28 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local useDesignTokens = require(Parent.Style).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local IconWithTooltip = require(Parent.AppBlox).IconWithTooltip
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local checkAndFormatPossibleLink = require(CollectionViews.checkAndFormatPossibleLink)

require(CollectionViews.SeeAllButtonType_Legacy)

local CollectionHeaderMenu = require(CollectionViews.CollectionHeaderMenu)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppSortHeaderAnchorTag = SharedFlags.FFlagLuaAppSortHeaderAnchorTag
local FFlagSduiComponentsUseFoundationTokens = SharedFlags.FFlagSduiComponentsUseFoundationTokens
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = SharedFlags.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local u62 = Images["icons/actions/truncationCollapse_small"]
local u63 = Images["icons/actions/cycleRight"]
local u64 = {
    tooltipSupportsVR = true,
    tooltipSupportsTenFootUi = true,
    AutomaticSize = Enum.AutomaticSize.Y,
}
u64.Size = UDim2.new(1, 0, 0, 0)

local function HeaderButton(a1)
    -- Line: 97
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val), React (val)
    -- upvalues: ImageSetLabel (val)
    -- types: a1: table
    local v1 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local Size_400 = v1.Size.Size_400
    local Emphasis = v1.Color.Content.Emphasis
    local image = a1.image
    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1}
    local Size = a1.Size or UDim2.new(0, Size_400, 0, Size_400)
    v2.Size = Size
    v2.Image = image
    v2.ImageColor3 = Emphasis.Color3
    v2.ImageTransparency = Emphasis.Transparency
    v2.LayoutOrder = a1.LayoutOrder
    v2.Rotation = a1.Rotation
    v2.AnchorPoint = a1.AnchorPoint
    v2.Position = a1.Position

    return createElement(ImageSetLabel, v2)
end

return React.memo(function(a1)
    -- Line: 126
    -- upvalues: Cryo (val), u64 (val), React (val), usePreferredInput (val)
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val), Responsive (val)
    -- upvalues: checkAndFormatPossibleLink (val), FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (val)
    -- upvalues: FFlagLuaAppSortHeaderAnchorTag (val), normalizeFontFace (val), HeaderButton (val), u63 (val), u62 (val)
    -- upvalues: IconWithTooltip (val), TooltipOrientation (val), CollectionHeaderMenu (val)
    -- types: a1: table
    local v1, v2
    local v3 = Cryo.Dictionary.join(u64, a1)
    local v4, u11 = React.useBinding(0)
    local v5 = React.useCallback(
        function(a1) -- Line: 130; upvalues: u11 (val)
            u11(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v6 = usePreferredInput()
    local v7 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local titleTypography = v3.titleTypography or v7.Typography.HeadingSmall
    local titleColor = v3.titleColor or v7.Color.Content.Emphasis
    local subtitleTypography = v3.subtitleTypography or v7.Typography.BodySmall
    local FontSize = v3.subtitleTypography and v3.subtitleTypography.FontSize
        or 17.64 * v7.Stroke.Standard
    local subtitleColor = v3.subtitleColor or v7.Color.Content.Default
    local Size_50 = v7.Size.Size_50
    local Size_300 = v7.Size.Size_300
    local v8 = if v3.hideButton or not (v6 ~= Responsive.Input.Directional) then
        false
    else
        not not v3.onActivate
    local Size_700 = v7.Size.Size_700
    local Size_100 = v7.Size.Size_100
    local Size_500 = v7.Size.Size_500
    local v9 = v3.tooltipInfoText ~= nil
    local u100 = if not v8 then 0 else Size_500
    local u111 = if not v9 then 0 else Size_700 + Size_300
    local v10 = if not v9 then 0 else u111
    local v11 = false

    if v3.subtitle ~= nil then
        v11 = v3.subtitle ~= ""
    end

    local v12, v13 = checkAndFormatPossibleLink(v3.subtitle)
    local onActivateSubtitle = if not v3.onActivateSubtitle then
        v3.onActivate
    else
        v3.onActivateSubtitle

    if v3.onActivateSubtitle then
        v12 = true
    end

    local v14 = v12 and not v3.hideSubtitleChevron and not v8
    local Size_250 = v7.Size.Size_250
    local u161 = if not v14 then 0 else Size_250
    local v15 = v12 and onActivateSubtitle ~= nil
    local menuItems = nil
    local Size_1000 = nil
    local u202 = nil

    if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        menuItems = if not v3.menuItems then
            nil
        else
            if not (#v3.menuItems > 0) then nil else v3.menuItems
        Size_1000 = v7.Size.Size_1000
        u202 = if not menuItems then 0 else Size_1000 + Size_300
    end

    local createElement = React.createElement
    local v16 = {
        Position = v3.Position,
        AutomaticSize = v3.AutomaticSize,
        Size = v3.Size,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = v3.LayoutOrder,
        ZIndex = v3.ZIndex,
    }
    local Tag = React.Tag
    v16[Tag] = if not FFlagLuaAppSortHeaderAnchorTag then nil else v3.headerTag
    v16[React.Change.AbsoluteSize] = v5
    local v17 = {}
    local createElement_2 = React.createElement
    local v18 = {Text = if not v8 then nil else ""}
    v18.Size = UDim2.new(1, if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then -v10 else -v10 - u202, 0, 0)
    v18.AutomaticSize = Enum.AutomaticSize.Y
    v18.BackgroundTransparency = 1
    v18.AnchorPoint = v3.AnchorPoint
    v18.BorderSizePixel = 0
    v18.AutoButtonColor = if not v8 then nil else false
    local Activated = React.Event.Activated
    v18[Activated] = if not v8 then nil else v3.onActivate
    v18.Active = v8
    v18.Selectable = v8
    local v19 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, Size_50),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v20 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v21 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, Size_100),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v21.Title = if typeof(v3.title) ~= "string" then
        if typeof(v3.title) ~= "function" then nil else v3.title()
    else
        React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = false,
                LayoutOrder = 1,
                Text = v3.title,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, 0, 0, 0),
                FontFace = normalizeFontFace(titleTypography.Font),
                TextSize = titleTypography.FontSize,
                TextTransparency = titleColor.Transparency,
                TextColor3 = titleColor.Color3,
                TextTruncate = Enum.TextTruncate.SplitWord,
                TextXAlignment = Enum.TextXAlignment.Left,
            },
            {
                UISizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {
                        MaxSize = v4:map(function(a1)
                            -- Line: 270
                            -- upvalues: FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (upval), u100 (val)
                            -- upvalues: u111 (val), u202 (ref)
                            -- types: a1: number
                            local v1 = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
                                a1 - u100 - u111
                            else
                                a1 - u100 - u111 - u202

                            if v1 > 0 then
                                return Vector2.new(v1, (1 / 0))
                            end

                            return nil
                        end),
                    }
                ),
            }
        )
    local v22 = v8
        and React.createElement(
            HeaderButton,
            {LayoutOrder = 2, Size = UDim2.fromOffset(Size_500, Size_500), image = u63}
        )
        or nil
    v21.SeeAllButton = v22
    v19.TitleContainer = createElement_4("Frame", v20, v21)

    if not v11 then
        v2 = nil
    else
        local createElement_9 = React.createElement
        v20 = {
            LayoutOrder = 2,
            Text = if not v15 then nil else "",
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }
        v20.AutoButtonColor = if not v15 then nil else false
        v22 = if not v15 then nil else onActivateSubtitle
        v20[React.Event.Activated] = v22
        v20.Active = v15
        v20.Selectable = v15
        v21 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, v7.Size.Size_50),
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        v21.Subtitle = React.createElement(
            "TextLabel",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextWrapped = false,
                Text = v13,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, 0, 0, 0),
                FontFace = normalizeFontFace(subtitleTypography.Font),
                TextSize = FontSize,
                TextTransparency = titleColor.Transparency,
                TextColor3 = subtitleColor.Color3,
                TextTruncate = Enum.TextTruncate.SplitWord,
                TextXAlignment = Enum.TextXAlignment.Left,
                RichText = v12,
            },
            {
                UISizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {
                        MaxSize = v4:map(function(a1)
                            -- Line: 326
                            -- upvalues: FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (upval), u161 (val)
                            -- upvalues: u202 (ref)
                            -- types: a1: number
                            local v1 = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
                                a1 - u161
                            else
                                a1 - u161 - u202

                            if v1 > 0 then
                                return Vector2.new(v1, (1 / 0))
                            end

                            return nil
                        end),
                    }
                ),
            }
        )
        v22 = v14
            and React.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.fromOffset(u161, u161),
                },
                {
                    Icon = React.createElement(
                        HeaderButton,
                        {
                            Rotation = 90,
                            image = u62,
                            Size = UDim2.new(1, v7.Size.Size_50, 1, v7.Size.Size_50),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }
                    ),
                }
            )
            or nil
        v21.SubtitleLinkArrow = v22
        v2 = createElement_9(if not v15 then "Frame" else "TextButton", v20, v21) or nil
    end

    v19.SubtitleFrame = v2
    v17.LeftContentFrame = createElement_2(if not v8 then "Frame" else "TextButton", v18, v19)

    if not v9 then
        v1 = nil
    else
        local createElement_15 = React.createElement
        v18 = {
            triggerPointName = "IconWithTooltip",
            tooltipOrientation = TooltipOrientation.Bottom,
            hoverText = v3.tooltipInfoText,
            onActivateTooltip = v3.onActivateInfoIcon,
            supportVR = v3.tooltipSupportsVR,
            supportTenFootUi = v3.tooltipSupportsTenFootUi,
            size = UDim2.new(0, Size_700, 0, Size_700),
        }
        v19 = if not v11 then
            UDim2.new(1, if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then 0 else -u202, 0.5, 0)
        else
            UDim2.new(1, if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then 0 else -u202, 0, 0)
        v18.position = v19
        v19 = if not v11 then Vector2.new(1, 0.5) else Vector2.new(1, 0)
        v18.anchorPoint = v19
        v1 = createElement_15(IconWithTooltip, v18) or nil
    end

    v17.IconWithTooltip = v1

    if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint or not menuItems then
        v1 = nil
    else
        local createElement_16 = React.createElement
        v18 = {BackgroundTransparency = 1, Size = UDim2.fromOffset(Size_1000, 0)}
        v19 = if not v11 then UDim2.fromScale(1, 0.5) else UDim2.fromScale(1, 0)
        v18.Position = v19
        v19 = if not v11 then Vector2.new(1, 0.5) else Vector2.new(1, 0)
        v18.AnchorPoint = v19
        v1 = createElement_16(
            "Frame",
            v18,
            {
                Menu = React.createElement(
                    CollectionHeaderMenu,
                    {
                        menuItems = menuItems,
                        anchorPoint = if not v11 then Vector2.new(0, 0.5) else Vector2.zero,
                    }
                ),
            }
        )
    end

    v17.HeaderMenu = v1

    return (createElement("Frame", v16, v17))
end)