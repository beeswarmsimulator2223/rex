-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionError.CancelUserSubscriptionErrorPrompt
-- Decompile time: 3.91 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u28 = UIBlox.App.ImageSet.Images["icons/status/error_large"]
local useScreenSize = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local ErrorStateEnum = require(CancelSubscriptionApp.Enums.ErrorStateEnum)
local u37 = {
    [ErrorStateEnum.Expiring] = "CoreScripts.CancelUserSubscriptionPrompt.ExpiringPrompt.Heading",
    [ErrorStateEnum.Unsubscribed] = "CoreScripts.CancelUserSubscriptionPrompt.UnsubscribedPrompt.Heading",
    [ErrorStateEnum.ErrorCancelling] = "CoreScripts.CancelUserSubscriptionPrompt.ErrorCancellingPrompt.Heading",
}
local u44 = {
    [ErrorStateEnum.Expiring] = "CoreScripts.CancelUserSubscriptionPrompt.ExpiringPrompt.Body",
    [ErrorStateEnum.Unsubscribed] = "CoreScripts.CancelUserSubscriptionPrompt.UnsubscribedPrompt.Body",
    [ErrorStateEnum.ErrorCancelling] = "CoreScripts.CancelUserSubscriptionPrompt.ErrorCancellingPrompt.Body",
}

return function(a1)
    -- Line: 30
    -- upvalues: useLocalization (val), u37 (val), u44 (val), React (val), InteractiveAlert (val), u28 (val)
    -- upvalues: ButtonType (val), useScreenSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        buttonText = "CoreScripts.CancelUserSubscriptionPrompt.Error.ButtonText",
        heading = u37[a1.errorState],
        bodyText = u44[a1.errorState],
    })
    local createElement = React.createElement
    local v2 = {title = v1.heading, titleIcon = u28, bodyText = v1.bodyText}
    local v3 = {}
    local v4 = {}
    local v5 = {isDefaultChild = true, buttonType = ButtonType.PrimarySystem}
    local v6 = {}
    local onDismiss = a1.onDismiss
        or function() -- Line: 46
        end
    v6.onActivated = onDismiss
    v6.text = v1.buttonText
    v6.delayInputSeconds = 0.75
    v6[React.Tag] = "data-testid=CancelSubscriptionApp_OkButton"
    v5.props = v6
    v4[1] = v5
    v3.buttons = v4
    v2.buttonStackInfo = v3
    v2.position = UDim2.fromScale(0.5, 0.5)
    v2.screenSize = useScreenSize()

    return createElement(InteractiveAlert, v2)
end