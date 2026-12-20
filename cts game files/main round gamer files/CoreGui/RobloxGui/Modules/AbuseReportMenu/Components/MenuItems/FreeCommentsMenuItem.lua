-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.MenuItems.FreeCommentsMenuItem
-- Decompile time: 0.94 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReportTextEntry = require(AbuseReportMenu.Components.ReportTextEntry)
local ReportMenuItem = require(AbuseReportMenu.Components.MenuItems.ReportMenuItem)
local Constants = require(AbuseReportMenu.Components.Constants)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), ReportMenuItem (val), ReportTextEntry (val), Constants (val)
    -- types: a1: table
    return React.createElement(
        ReportMenuItem,
        {
            label = "Abuse Description",
            isRightComponentFullWidth = true,
            layoutOrder = a1.layoutOrder,
            rightComponent = React.createElement(
                ReportTextEntry,
                {
                    layoutOrder = a1.layoutOrder,
                    text = a1.comment,
                    placeholderText = a1.placeholderText,
                    onUpdate = a1.onUpdate,
                }
            ),
            heightOverride = Constants.FreeCommentsMenuItemHeight,
            menuContainerWidth = a1.menuContainerWidth,
            isSmallPortraitViewport = a1.isSmallPortraitViewport,
        }
    )
end