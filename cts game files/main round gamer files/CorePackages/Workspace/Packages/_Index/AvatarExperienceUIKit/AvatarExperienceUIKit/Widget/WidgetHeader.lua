-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Widget.WidgetHeader
-- Decompile time: 8.56 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local IconWithTooltip = require(Parent.AppBlox).IconWithTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local useDesignTokens = require(Parent.Style).useDesignTokens
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXWidgetHeaderTreatEmptyTextAsNil = AvatarExperienceFlags.FFlagAXWidgetHeaderTreatEmptyTextAsNil
local FFlagAXCatalogItemInformationPopover = AvatarExperienceFlags.FFlagAXCatalogItemInformationPopover
local FFlagAXWidgetHeaderFlexLayout = AvatarExperienceFlags.FFlagAXWidgetHeaderFlexLayout

local function nonEmptyOrNil(a1) -- Line: 42; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

return function(a1)
    -- Line: 46
    -- upvalues: React (val), useDesignTokens (val), useLocalization (val), FFlagAXWidgetHeaderTreatEmptyTextAsNil (val)
    -- upvalues: FFlagAXCatalogItemInformationPopover (val), normalizeFontFace (val)
    -- upvalues: FFlagAXWidgetHeaderFlexLayout (val), IconWithTooltip (val), TooltipOrientation (val), Button (val)
    -- upvalues: ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local createElement_11, createElement_16, descriptionText_2, titleText_2, v1, v2, v3, v4, v5
    local v6, u6 = React.useBinding(Vector2.new())
    local u8 = useDesignTokens()
    local v7 = useLocalization({
        seeAllButtonText = "Feature.Catalog.ActionSeeAll",
        title = a1.titleKey,
        description = a1.descriptionKey,
    })

    if not FFlagAXWidgetHeaderTreatEmptyTextAsNil then
        titleText_2 = if not a1.titleText then v7.title else a1.titleText
        descriptionText_2 = if not a1.descriptionText then
            v7.description
        else
            a1.descriptionText
    else
        local titleText = a1.titleText
        v4 = if titleText == nil then nil else if titleText == "" then nil else titleText

        if not v4 then
            local title = v7.title
            v4 = if title == nil then nil else if title == "" then nil else title
        end

        titleText_2 = v4
        local descriptionText = a1.descriptionText
        v4 = if descriptionText == nil then nil else if descriptionText == "" then nil else descriptionText

        if not v4 then
            local description = v7.description
            v4 = if description == nil then nil else if description == "" then nil else description
        end

        descriptionText_2 = v4
    end

    v4 = FFlagAXCatalogItemInformationPopover

    if v4 then
        v4 = false

        if a1.informationPopoverText ~= nil then
            v4 = false

            if a1.informationPopoverText ~= "" then
                v4 = a1.onInformationIconActivated ~= nil
            end
        end
    end

    if not titleText_2 then
        v5 = nil
    else
        local createElement = React.createElement
        local v8 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Text = titleText_2,
            FontFace = normalizeFontFace(u8.Typography.HeadingSmall.Font),
            TextSize = u8.Typography.HeadingSmall.FontSize,
            LineHeight = u8.Typography.HeadingSmall.LineHeight,
            TextColor3 = u8.Color.Content.Emphasis.Color3,
            TextTransparency = u8.Color.Content.Emphasis.Transparency,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
        local v9 = if not v4 then UDim2.fromScale(1, 0) else UDim2.fromOffset(0, 0)
        v8.Size = v9
        v8.AutomaticSize = if not v4 then Enum.AutomaticSize.Y else Enum.AutomaticSize.XY
        v8.TextXAlignment = Enum.TextXAlignment.Left
        v5 = createElement(
            "TextLabel",
            v8,
            {
                UIFlexItem = if not v4 then
                    nil
                else
                    React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Shrink}
                    ),
                UISizeConstraint = if FFlagAXWidgetHeaderFlexLayout or not a1.seeAllCallback then
                    nil
                else
                    React.createElement(
                        "UISizeConstraint",
                        {
                            MinSize = v6:map(function(a1) -- Line: 98; types: a1: userdata
                                return Vector2.new(0, a1.Y)
                            end),
                        }
                    ),
            }
        )
    end

    local v10 = if not titleText_2 then
        nil
    else
        if not v4 then
            v5
        else
            React.createElement(
                "Frame",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalFlex = Enum.UIFlexAlignment.Fill,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, u8.Size.Size_100),
                        }
                    ),
                    Title = v5,
                    InformationIcon = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromOffset(0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                        },
                        {
                            UIFlexItem = React.createElement(
                                "UIFlexItem",
                                {FlexMode = Enum.UIFlexMode.None}
                            ),
                            Icon = React.createElement(
                                IconWithTooltip,
                                {
                                    triggerPointName = "CatalogItemInformationTooltip",
                                    supportTenFootUi = true,
                                    supportVR = true,
                                    tooltipOrientation = TooltipOrientation.Right,
                                    hoverText = a1.informationPopoverText,
                                    onActivateTooltip = a1.onInformationIconActivated,
                                }
                            ),
                        }
                    ),
                }
            )
    local createElement_9 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.LayoutOrder,
    }
    local v12 = {
        UIListLayout = if not FFlagAXWidgetHeaderFlexLayout then
            nil
        else
            React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, u8.Size.Size_300),
                }
            ),
    }

    if titleText_2 then
        createElement_11 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = if not FFlagAXWidgetHeaderFlexLayout then nil else 1,
        }
        v3 = if not FFlagAXWidgetHeaderFlexLayout then
            if not a1.seeAllCallback then
                UDim2.new(1, 0, 0, 0)
            else
                v6:map(function(a1) -- Line: 187; upvalues: u8 (val); types: a1: userdata
                    return UDim2.new(1, 0 - (a1.X + u8.Size.Size_300), 0, 0)
                end)
        else
            UDim2.new(1, 0, 0, 0)
        v2.Size = v3
        v2.AutomaticSize = Enum.AutomaticSize.Y
        v1 = createElement_11(
            "Frame",
            v2,
            {
                UIFlexItem = if not FFlagAXWidgetHeaderFlexLayout then
                    nil
                else
                    React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Shrink}
                    ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, u8.Size.Size_100),
                    }
                ),
                Title = v10,
                Description = if not descriptionText_2 then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            Text = descriptionText_2,
                            FontFace = normalizeFontFace(u8.Typography.BodyLarge.Font),
                            TextSize = u8.Typography.BodyLarge.FontSize,
                            TextColor3 = u8.Color.Content.Default.Color3,
                            TextTransparency = u8.Color.Content.Default.Transparency,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                            Size = UDim2.fromScale(1, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
            }
        )
    elseif not descriptionText_2 then
        v1 = nil
    else
        createElement_11 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = if not FFlagAXWidgetHeaderFlexLayout then nil else 1,
        }
        v3 = if not FFlagAXWidgetHeaderFlexLayout then
            if not a1.seeAllCallback then
                UDim2.new(1, 0, 0, 0)
            else
                v6:map(function(a1) -- Line: 187; upvalues: u8 (val); types: a1: userdata
                    return UDim2.new(1, 0 - (a1.X + u8.Size.Size_300), 0, 0)
                end)
        else
            UDim2.new(1, 0, 0, 0)
        v2.Size = v3
        v2.AutomaticSize = Enum.AutomaticSize.Y
        v1 = createElement_11(
            "Frame",
            v2,
            {
                UIFlexItem = if not FFlagAXWidgetHeaderFlexLayout then
                    nil
                else
                    React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Shrink}
                    ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, u8.Size.Size_100),
                    }
                ),
                Title = v10,
                Description = if not descriptionText_2 then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            Text = descriptionText_2,
                            FontFace = normalizeFontFace(u8.Typography.BodyLarge.Font),
                            TextSize = u8.Typography.BodyLarge.FontSize,
                            TextColor3 = u8.Color.Content.Default.Color3,
                            TextTransparency = u8.Color.Content.Default.Transparency,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                            Size = UDim2.fromScale(1, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
            }
        )
    end

    v12.TitleDescriptionFrame = v1

    if not FFlagAXWidgetHeaderFlexLayout then
        if not a1.seeAllCallback then
            v1 = nil
        else
            createElement_16 = React.createElement
            v2 = {
                buttonType = ButtonType.Secondary,
                anchorPoint = Vector2.new(1, 0),
                position = UDim2.fromScale(1, 0),
                text = v7.seeAllButtonText,
                fitContent = true,
                standardSize = StandardButtonSize.XSmall,
                onActivated = a1.seeAllCallback,
                buttonRef = a1.seeAllRef,
            }

            v2[React.Change.AbsoluteSize] = function(a1) -- Line: 244; upvalues: u6 (val)
                u6(a1.AbsoluteSize)
            end

            v2.NextSelectionDown = a1.NextSelectionDown
            v2.NextSelectionUp = a1.NextSelectionUp
            v1 = createElement_16(Button, v2)
        end
    elseif a1.seeAllCallback then
        v1 = React.createElement(
            Button,
            {
                layoutOrder = 2,
                fitContent = true,
                buttonType = ButtonType.Secondary,
                text = v7.seeAllButtonText,
                standardSize = StandardButtonSize.XSmall,
                onActivated = a1.seeAllCallback,
                buttonRef = a1.seeAllRef,
                NextSelectionDown = a1.NextSelectionDown,
                NextSelectionUp = a1.NextSelectionUp,
            }
        )
    elseif not a1.seeAllCallback then
        v1 = nil
    else
        createElement_16 = React.createElement
        v2 = {
            buttonType = ButtonType.Secondary,
            anchorPoint = Vector2.new(1, 0),
            position = UDim2.fromScale(1, 0),
            text = v7.seeAllButtonText,
            fitContent = true,
            standardSize = StandardButtonSize.XSmall,
            onActivated = a1.seeAllCallback,
            buttonRef = a1.seeAllRef,
        }

        v2[React.Change.AbsoluteSize] = function(a1) -- Line: 244; upvalues: u6 (val)
            u6(a1.AbsoluteSize)
        end

        v2.NextSelectionDown = a1.NextSelectionDown
        v2.NextSelectionUp = a1.NextSelectionUp
        v1 = createElement_16(Button, v2)
    end

    v12.SeeAll = v1

    return createElement_9("Frame", v11, v12)
end