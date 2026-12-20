-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionRequest.CancelUserSubscriptionRequestPrompt
-- Decompile time: 3.78 ms

local Parent = script:FindFirstAncestor("CancelSubscriptionApp").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useScreenSize = (require(Parent.EconomyCommonCoreScriptHooks)).useScreenSize
local u29 = {
    heading = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.Heading",
    bodyText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.Body",
    noButtonText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.DontCancelButton",
    yesButtonText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.YesCancelButton",
}

return function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), u29 (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- upvalues: useScreenSize (val)
    -- types: a1: table
    local v1 = useLocalization(u29)
    local v2 = v1.bodyText:gsub("{date}", a1.expirationDate)
    local createElement = React.createElement
    local v3 = {title = v1.heading, bodyText = v2}
    local v4 = {forcedFillDirection = Enum.FillDirection.Horizontal}
    local v5 = {}
    local v6 = {isDefaultChild = true}
    local v7 = {}
    local onCancel = a1.onCancel
        or function() -- Line: 35
        end
    v7.onActivated = onCancel
    v7.text = v1.noButtonText
    v7.delayInputSeconds = 0.75
    v7[React.Tag] = "data-testid=CancelSubscriptionApp_DontCancelButton"
    v6.props = v7
    v7 = {isDefaultChild = false, buttonType = ButtonType.PrimarySystem}
    local v8 = {}
    local onConfirm = a1.onConfirm
        or function() -- Line: 45
        end
    v8.onActivated = onConfirm
    v8.text = v1.yesButtonText
    v8.delayInputSeconds = 0.75
    v8[React.Tag] = "data-testid=CancelSubscriptionApp_YesCancelButton"
    v7.props = v8
    v5[1] = v6
    v5[2] = v7
    v4.buttons = v5
    v3.buttonStackInfo = v4
    v3.position = UDim2.fromScale(0.5, 0.5)
    v3.screenSize = useScreenSize()

    return createElement(InteractiveAlert, v3)
end