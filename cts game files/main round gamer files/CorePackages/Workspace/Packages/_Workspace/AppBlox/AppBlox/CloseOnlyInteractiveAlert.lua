-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.CloseOnlyInteractiveAlert
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType

return function(a1)
    -- Line: 21
    -- upvalues: useScreenSize (val), useLocalization (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = useLocalization({closeButtonText = "Feature.ProfileBadges.action.close"})
    local createElement = React.createElement
    local v3 = {screenSize = v1, title = a1.title, bodyText = a1.body}
    local v4 = {}
    local v5 = {}
    local v6 = {buttonType = ButtonType.Secondary}
    local v7 = {onActivated = a1.closeAlert}
    local buttonText = a1.buttonText or v2.closeButtonText
    v7.text = buttonText
    v6.props = v7
    v5[1] = v6
    v4.buttons = v5
    v3.buttonStackInfo = v4
    v3.onCloseClicked = if not a1.showCloseButton then nil else a1.closeAlert

    return createElement(InteractiveAlert, v3)
end