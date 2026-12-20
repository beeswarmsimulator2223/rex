-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.MenuItems.ReportMenuItem
-- Decompile time: 5.18 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local TextService = game:GetService("TextService")
local CorePackages = game:GetService("CorePackages")
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local UIBlox = require(CorePackages.Packages.UIBlox)
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local useStyle = UIBlox.Core.Style.useStyle
local Constants = require(AbuseReportMenu.Components.Constants)
local getMenuItemDimensions = require(AbuseReportMenu.Components.getMenuItemDimensions)

return function(a1)
    -- Line: 23
    -- upvalues: useStyle (val), getMenuItemDimensions (val), Constants (val), React (val), TextService (val)
    -- upvalues: AppFonts (val), Cryo (val)
    local u2 = useStyle()
    local Size_150 = if a1.label == "" then
        0
    else
        if not a1.isRightComponentFullWidth then u2.Tokens.Size.Size_150 else 0
    local Theme = u2.Theme
    local u16 = getMenuItemDimensions(a1.menuContainerWidth)
    local u25 = math.max(a1.menuContainerWidth - Constants.MenuItemDynamicWidthOffset, u16.LeftWidth + u16.RightWidth)
    local v1, u32 = React.useState(u2.Tokens.Size.Size_1000)

    React.useEffect(
        function()
            -- Line: 37
            -- upvalues: u32 (val), u2 (val), TextService (upval), a1 (val), u16 (val), AppFonts (upval), u25 (val)
            u32((math.max(u2.Tokens.Size.Size_1000, (TextService:GetTextSize(a1.label, u16.TextSize, AppFonts.default:getMedium(), (Vector2.new(if not a1.isSmallPortraitViewport then u16.LeftWidth else u25, (1 / 0))))).Y)))
        end,
        {}
    )

    local v2 = {}
    local createElement = React.createElement
    local v3 = {
        FillDirection = if not a1.isSmallPortraitViewport then
            Enum.FillDirection.Horizontal
        else
            Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v4 = if not a1.isSmallPortraitViewport then
        UDim.new(0, 0)
    else
        UDim.new(0, Size_150)
    v3.Padding = v4
    v2.Layout = createElement("UIListLayout", v3)
    v2.Padding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, Size_150),
            PaddingBottom = UDim.new(0, Size_150),
        }
    )

    if not a1.isRightComponentFullWidth then
        local createElement_5, v5, v6, v7
        local v8 = math.max(0, a1.menuContainerWidth - u16.LeftWidth - u16.RightWidth - Constants.MenuItemDynamicWidthOffset)
        local join_2 = Cryo.Dictionary.join
        v4 = {}

        if a1.label ~= "" then
            createElement_5 = React.createElement
            v6 = {
                LayoutOrder = 1,
                TextWrapped = true,
                BackgroundTransparency = 1,
                Text = a1.label,
                Font = AppFonts.default:getMedium(),
                TextColor3 = Theme.TextEmphasis.Color,
                TextTransparency = Theme.TextEmphasis.Transparency,
                TextSize = u16.TextSize,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
            v7 = if not a1.isSmallPortraitViewport then
                UDim2.new(0, u16.LeftWidth, 0, v1)
            else
                UDim2.new(0, u25, 0, 0)
            v6.Size = v7
            v6.AutomaticSize = Enum.AutomaticSize.Y
            v5 = createElement_5("TextLabel", v6)
        elseif a1.isSmallPortraitViewport then
            v5 = nil
        else
            createElement_5 = React.createElement
            v6 = {
                LayoutOrder = 1,
                TextWrapped = true,
                BackgroundTransparency = 1,
                Text = a1.label,
                Font = AppFonts.default:getMedium(),
                TextColor3 = Theme.TextEmphasis.Color,
                TextTransparency = Theme.TextEmphasis.Transparency,
                TextSize = u16.TextSize,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
            v7 = if not a1.isSmallPortraitViewport then
                UDim2.new(0, u16.LeftWidth, 0, v1)
            else
                UDim2.new(0, u25, 0, 0)
            v6.Size = v7
            v6.AutomaticSize = Enum.AutomaticSize.Y
            v5 = createElement_5("TextLabel", v6)
        end

        v4.Label = v5
        v4.MiddleSpaceHolder = if not a1.isSmallPortraitViewport then
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(0, v8, 0, Constants.MenuItemHeight),
                }
            )
        else
            nil
        local createElement_7 = React.createElement
        v6 = {BackgroundTransparency = 1, LayoutOrder = 3}
        v7 = if not a1.isSmallPortraitViewport then
            UDim2.new(0, u16.RightWidth, 0, Constants.MenuItemHeight)
        else
            UDim2.new(0, u25, 0, 0)
        v6.Size = v7
        v6.AutomaticSize = Enum.AutomaticSize.Y
        v4.RightComponentWrapper = createElement_7(
            "Frame",
            v6,
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = if not a1.isSmallPortraitViewport then
                            nil
                        else
                            Enum.HorizontalAlignment.Left,
                    }
                ),
                RightComponent = a1.rightComponent,
            }
        )
        v2 = join_2(v2, v4)
    else
        v2 = Cryo.Dictionary.join(
            v2,
            {
                RightComponentWrapper = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Size = UDim2.new(0, math.max(a1.menuContainerWidth - Constants.MenuItemDynamicWidthOffset, u16.LeftWidth + u16.RightWidth), 0, Constants.MenuItemHeight),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                            }
                        ),
                        RightComponent = a1.rightComponent,
                    }
                ),
            }
        )
    end

    local heightOverride = v1

    if a1.heightOverride then
        heightOverride = a1.heightOverride
    end

    local createElement_9 = React.createElement
    v4 = {BackgroundTransparency = 1}
    v4.Size = UDim2.new(1, 0, 0, heightOverride)
    v4.AutomaticSize = if a1.isRightComponentFullWidth then
        Enum.AutomaticSize.Y
    else
        if not a1.isSmallPortraitViewport then nil else Enum.AutomaticSize.Y
    v4.LayoutOrder = a1.layoutOrder

    return createElement_9("Frame", v4, v2)
end