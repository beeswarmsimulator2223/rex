-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.MenuItems.ButtonReportMenuItem
-- Decompile time: 0.87 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReportMenuItem = require(AbuseReportMenu.Components.MenuItems.ReportMenuItem)

return function(a1) -- Line: 14; upvalues: React (val), ReportMenuItem (val)
    return React.createElement(
        ReportMenuItem,
        {
            label = a1.label,
            layoutOrder = a1.layoutOrder,
            rightComponent = a1.button,
            menuContainerWidth = a1.menuContainerWidth,
            isSmallPortraitViewport = a1.isSmallPortraitViewport,
        }
    )
end