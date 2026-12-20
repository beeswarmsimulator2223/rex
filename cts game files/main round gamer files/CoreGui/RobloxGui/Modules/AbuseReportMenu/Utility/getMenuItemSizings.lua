-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Utility.getMenuItemSizings
-- Decompile time: 0.85 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle

function getMenuItemSizings() -- Line: 10; upvalues: useStyle (val), Constants (val)
    local v1 = useStyle()
    return {
        ItemPadding = v1.Tokens.Size.Size_250,
        DropdownTextSize = v1.Tokens.FontSize.FontSize_400,
        FontStyle = Constants.ReportMenuFontStyle,
        ButtonSize = Constants.ReportMenuButtonSizeConsole,
        ButtonInsideVerticalPadding = v1.Tokens.Size.Size_100,
    }
end

return getMenuItemSizings