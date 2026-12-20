-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.MenuItems.DropdownReportMenuItem
-- Decompile time: 2.67 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local DropdownMenu = UIBlox.App.Menu.DropdownMenu
local ReportMenuItem = require(AbuseReportMenu.Components.MenuItems.ReportMenuItem)
local useStyle = UIBlox.Core.Style.useStyle
local getMenuItemSizings = require(AbuseReportMenu.Utility.getMenuItemSizings)
local FFlagHideShortcutsOnReportDropdown = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local Cryo = require(CorePackages.Packages.Cryo)

return function(a1)
    -- Line: 29
    -- upvalues: useStyle (val), getMenuItemSizings (val), React (val), AppFonts (val), DropdownMenu (val), Cryo (val)
    -- upvalues: FFlagHideShortcutsOnReportDropdown (val), ReportMenuItem (val)
    local Theme = useStyle().Theme
    return React.createElement(
        ReportMenuItem,
        {
            label = a1.label,
            layoutOrder = a1.layoutOrder,
            rightComponent = if a1.readonlyValue == nil then
                React.createElement(
                    DropdownMenu,
                    {
                        errorState = false,
                        showDropShadow = true,
                        fixedListHeight = 180,
                        placeholder = a1.placeholderText,
                        onChange = a1.onSelect,
                        height = UDim.new(0, 48),
                        screenSize = Vector2.new(2400, 1800),
                        cellDatas = Cryo.List.map(
                            a1.selections,
                            function(a1) -- Line: 58
                                return {text = a1}
                            end
                        ),
                        onMenuOpenChange = if not FFlagHideShortcutsOnReportDropdown then nil else a1.onMenuOpenChange,
                    }
                )
            else
                React.createElement(
                    "TextLabel",
                    {
                        TextWrapped = true,
                        BackgroundTransparency = 1,
                        Text = a1.readonlyValue,
                        Font = AppFonts.default:getMedium(),
                        TextColor3 = Theme.TextEmphasis.Color,
                        TextTransparency = Theme.TextMuted.Transparency,
                        TextSize = (getMenuItemSizings()).DropdownTextSize,
                        TextXAlignment = if not a1.isSmallPortraitViewport then
                            Enum.TextXAlignment.Center
                        else
                            Enum.TextXAlignment.Left,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1, 0, 0, a1.minHeight),
                    }
                ),
            menuContainerWidth = a1.menuContainerWidth,
            isSmallPortraitViewport = a1.isSmallPortraitViewport,
        }
    )
end