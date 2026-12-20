-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.ReportTypeSelector
-- Decompile time: 4.91 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local Constants = require(AbuseReportMenu.Components.Constants)
local getMenuItemDimensions = require(AbuseReportMenu.Components.getMenuItemDimensions)
local getMenuItemSizings = require(AbuseReportMenu.Utility.getMenuItemSizings)
local TextButton = UIBlox.App.Button.TextButton
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize

return function(a1)
    -- Line: 29
    -- upvalues: useStyle (val), getMenuItemDimensions (val), getMenuItemSizings (val), Constants (val), React (val)
    -- upvalues: AppFonts (val), IconButton (val), IconSize (val), Images (val), TextButton (val)
    -- types: a1: table
    local Size_200 = useStyle().Tokens.Size.Size_200
    local v1 = getMenuItemDimensions(a1.menuWidth)
    local v2 = getMenuItemSizings()
    local MenuItemHeightTight = Constants.MenuItemHeightTight
    local v3 = math.max(a1.menuWidth - Constants.MenuItemDynamicWidthOffset, v1.LeftWidth + v1.RightWidth)
    local isSmallPortraitViewport = a1.isSmallPortraitViewport
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        FillDirection = if not isSmallPortraitViewport then
            Enum.FillDirection.Horizontal
        else
            Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }
    local v7 = if not isSmallPortraitViewport then UDim.new(0, 0) else UDim.new(0, Size_200)
    v6.Padding = v7
    v5.Layout = createElement_2("UIListLayout", v6)
    local createElement_3 = React.createElement
    v6 = {
        LayoutOrder = 1,
        TextTransparency = 0,
        TextWrapped = true,
        BackgroundTransparency = 1,
        Text = a1.label,
        Font = AppFonts.default:getMedium(),
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = v1.TextSize,
        AutomaticSize = Enum.AutomaticSize.Y,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    v7 = if not isSmallPortraitViewport then
        UDim2.new(0, v1.LeftWidth, 0, Constants.MenuItemHeight)
    else
        UDim2.fromOffset(v3, 0)
    v6.Size = v7
    v5.Label = createElement_3("TextLabel", v6)
    v5.MiddleWidthHolder = if not isSmallPortraitViewport then
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0, math.max(0, a1.menuWidth - v1.LeftWidth - v1.RightWidth - 100), 0, Constants.MenuItemHeight),
            }
        )
    else
        nil
    local createElement_5 = React.createElement
    v6 = {BackgroundTransparency = 1, LayoutOrder = 3}
    v7 = if not isSmallPortraitViewport then
        UDim2.new(0, v1.RightWidth, 1, 0)
    else
        UDim2.fromOffset(v3, MenuItemHeightTight)
    v6.Size = v7
    v5.Container = createElement_5(
        "Frame",
        v6,
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = if not isSmallPortraitViewport then
                        Enum.HorizontalAlignment.Center
                    else
                        Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            LeftChevron = if not a1.isSelectionDisabled then
                React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        size = UDim2.fromOffset(32, 32),
                        iconSize = IconSize.Medium,
                        icon = Images["icons/actions/cycleLeft"],
                        onActivated = a1.onClickLeft,
                    }
                )
            else
                nil,
            ButtonContainer = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.new(0, v1.RightWidth - 64, 0, 0),
                },
                {
                    ToggleButton = React.createElement(
                        TextButton,
                        {
                            layoutOrder = 2,
                            size = UDim2.new(1, 0, 1, 0),
                            text = a1.abuseType,
                            onActivated = a1.onClickRight,
                            isDisabled = a1.isSelectionDisabled,
                            fontStyle = v2.FontStyle,
                            verticalPadding = v2.ButtonInsideVerticalPadding,
                        }
                    ),
                }
            ),
            RightChevron = if not a1.isSelectionDisabled then
                React.createElement(
                    IconButton,
                    {
                        layoutOrder = 3,
                        size = UDim2.fromOffset(32, 32),
                        iconSize = IconSize.Medium,
                        icon = Images["icons/actions/cycleRight"],
                        onActivated = a1.onClickRight,
                    }
                )
            else
                nil,
        }
    )

    return createElement("Frame", v4, v5)
end