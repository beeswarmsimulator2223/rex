-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.MenuItems.ModalBasedSelectorMenuItem
-- Decompile time: 1.47 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ModalBasedSelector = require(AbuseReportMenu.Components.ModalBasedSelector)
local ReportMenuItem = require(AbuseReportMenu.Components.MenuItems.ReportMenuItem)

return function(a1) -- Line: 15; upvalues: React (val), ReportMenuItem (val), ModalBasedSelector (val)
    return React.createElement(
        ReportMenuItem,
        {
            label = a1.label,
            layoutOrder = a1.layoutOrder,
            rightComponent = React.createElement(ModalBasedSelector, a1),
            menuContainerWidth = a1.menuContainerWidth,
            isSmallPortraitViewport = a1.isSmallPortraitViewport,
            placeholderText = a1.placeholderText,
        }
    )
end