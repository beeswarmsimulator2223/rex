-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog.Components.AlertPrompt
-- Decompile time: 2.94 ms

local Parent = script:FindFirstAncestor("VerifiedParentalConsentDialog").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        GoToSettings = "Common.VerifiedParentalConsent.Action.GoToSettings",
        Cancel = "Common.VerifiedParentalConsent.Action.Cancel",
        Close = "Common.VerifiedParentalConsent.Action.Close",
    })
    local createElement = React.createElement
    local v3 = {title = a1.title, titleIcon = a1.titleIcon, bodyText = a1.bodyText}
    local v4 = {}

    if not a1.isActionable then
        v1 = {{props = {onActivated = a1.onDismiss, text = v2.Close}}}
    else
        v1 = {}
        local v5 = {buttonType = ButtonType.PrimarySystem}
        local v6 = {}
        local onAction = if not a1.onAction then a1.onDismiss else a1.onAction
        v6.onActivated = onAction
        v6.text = v2.GoToSettings
        v5.props = v6
        v6 = {props = {onActivated = a1.onDismiss, text = v2.Cancel}}
        v1[1] = v5
        v1[2] = v6
    end

    v4.buttons = v1
    v3.buttonStackInfo = v4
    v3.position = UDim2.fromScale(0.5, 0.5)
    v3.screenSize = a1.screenSize
    v3.middleContent = a1.middleContent

    return createElement(InteractiveAlert, v3)
end