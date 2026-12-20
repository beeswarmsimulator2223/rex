-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Dialogs.ReportCompleteDialog
-- Decompile time: 2.46 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalizedStrings = require(GenericAbuseReporting.LocalizationKeys.useLocalizedStrings)
local MODAL_POSITION_OFFSET = require(GenericAbuseReporting.Common.MODAL_POSITION_OFFSET)
local getModalPlacement = require(GenericAbuseReporting.Common.getModalPlacement)
local FFlagAbuseReportCenteredDialogs = require(GenericAbuseReporting.Flags.FFlagAbuseReportCenteredDialogs)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector

return function(a1)
    -- Line: 42
    -- upvalues: useLocalization (val), useLocalizedStrings (val), useLayerCollector (val)
    -- upvalues: FFlagAbuseReportCenteredDialogs (val), getModalPlacement (val), React (val), InteractiveAlert (val)
    -- upvalues: MODAL_POSITION_OFFSET (val), ButtonType (val)
    -- types: a1: table
    local v1 = a1.localizationKeys and useLocalization(a1.localizationKeys)
        or useLocalizedStrings()
    local v2 = useLayerCollector()
    local absoluteSize = v2.absoluteSize
    local v3 = if not FFlagAbuseReportCenteredDialogs then
        nil
    else
        getModalPlacement(v2.insets.top, a1.isCentered)
    local createElement = React.createElement
    local v4 = {
        screenSize = Vector2.new(absoluteSize.X, absoluteSize.Y - v2.insets.top),
        title = v1.completeTitle,
        bodyText = v1.completeDescription,
    }
    local anchorPoint = if not FFlagAbuseReportCenteredDialogs then
        Vector2.new(0.5, 0)
    else
        v3.anchorPoint
    v4.anchorPoint = anchorPoint
    local position = if not FFlagAbuseReportCenteredDialogs then
        UDim2.new(0.5, 0, 0, v2.insets.top + MODAL_POSITION_OFFSET)
    else
        v3.position
    v4.position = position
    local buttonStackInfo = a1.buttonStackInfo
        or {
            buttons = {
                {
                    buttonType = ButtonType.Secondary,
                    props = {onActivated = a1.onDismiss, text = v1.completeClose},
                },
            },
        }
    v4.buttonStackInfo = buttonStackInfo
    v4.middleContent = a1.middleContent

    return createElement(InteractiveAlert, v4)
end