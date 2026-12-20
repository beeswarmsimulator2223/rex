-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutReportLogs
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local InputSize = Foundation.Enums.InputSize
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local SharedFlags = require(Parent.SharedFlags)
local FFlagCTAChangeMorePageFlyoutButtonText = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonText
local FFlagFlyoutMediumBottomActionButtons = SharedFlags.FFlagFlyoutMediumBottomActionButtons

return function(a1)
    -- Line: 24
    -- upvalues: useRoactService (val), AppEventIngestService (val), React (val), FlyoutContentSettings (val)
    -- upvalues: FlyoutAnalytics (val), useLocalization (val), FFlagCTAChangeMorePageFlyoutButtonText (val)
    -- upvalues: Foundation (val), ButtonVariant (val), FFlagFlyoutMediumBottomActionButtons (val), InputSize (val)
    -- upvalues: ButtonSize (val)
    -- types: a1: table
    local u3 = useRoactService(AppEventIngestService)
    local useCallback = React.useCallback
    local v1 = {a1.openReportLogConfirmation, a1.closeDrawer, u3}
    local v2 = useCallback(
        function() -- Line: 26; upvalues: a1 (val), FlyoutContentSettings (upval), FlyoutAnalytics (upval), u3 (val)
            a1.closeDrawer()

            if a1.openReportLogConfirmation then
                a1.openReportLogConfirmation()
            end

            local ReportLogs = FlyoutContentSettings.ItemType.ReportLogs
            FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent(u3, ReportLogs)
        end,
        v1
    )
    local v3 = useLocalization({
        text = if not FFlagCTAChangeMorePageFlyoutButtonText then
            "CommonUI.Features.Label.ReportLogs"
        else
            "CommonUI.Features.Label.ReportLogsSentenceCase",
    })
    local createElement = React.createElement
    local Button = Foundation.Button
    local v4 = {
        testId = "--core-ui-flyout-button-report-logs",
        isDisabled = false,
        text = v3.text,
        variant = ButtonVariant.Standard,
        LayoutOrder = a1.layoutOrder,
    }
    local Medium = if not FFlagFlyoutMediumBottomActionButtons then
        ButtonSize.Large
    else
        InputSize.Medium
    v4.size = Medium
    v4.width = UDim.new(1, 0)
    v4.onActivated = v2

    return createElement(Button, v4)
end