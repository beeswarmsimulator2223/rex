-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.Containers.ReportExperienceMenuItemsContainer
-- Decompile time: 1.90 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local getMenuItemsFromConfigs = require(AbuseReportMenu.MenuConfigs.getMenuItemsFromConfigs)
local getMenuItemSizings = require(AbuseReportMenu.Utility.getMenuItemSizings)
local ReportExperienceMenuItemConfigList = require(AbuseReportMenu.MenuConfigs.Experience.ReportExperienceMenuItemConfigList)

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local Cryo = require(CorePackages.Packages.Cryo)
local reportExperienceUIStateReducer = require(AbuseReportMenu.Reducers.reportExperienceUIStateReducer)

return function(a1)
    -- Line: 17
    -- upvalues: getMenuItemSizings (val), React (val), reportExperienceUIStateReducer (val), Constants (val)
    -- upvalues: getMenuItemsFromConfigs (val), ReportExperienceMenuItemConfigList (val), Cryo (val)
    -- types: a1: table
    local v1 = getMenuItemSizings()
    local v2, v3 = React.useReducer(reportExperienceUIStateReducer, Constants.InitExperienceUIState)
    local useEffect = React.useEffect
    local v4 = {a1.utilityProps.isReportTabVisible}

    useEffect(
        function() -- Line: 21; upvalues: a1 (val), Constants (upval)
            if a1.utilityProps.isReportTabVisible then
                a1.utilityProps.analyticsDispatch({type = Constants.AnalyticsActions.SwitchToExperienceInitialSelections})
            end
        end,
        v4
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            MenuItems = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                (Cryo.Dictionary.join(
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, v1.ItemPadding),
                            }
                        ),
                    },
                    (getMenuItemsFromConfigs(v2, v3, a1.utilityProps, ReportExperienceMenuItemConfigList, a1.isSmallPortraitViewport))
                ))
            ),
        }
    )
end