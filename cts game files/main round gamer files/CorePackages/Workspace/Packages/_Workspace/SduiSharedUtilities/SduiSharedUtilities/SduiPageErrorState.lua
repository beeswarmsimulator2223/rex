-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPageErrorState
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SystemBanner = Foundation.SystemBanner
local AlertSeverity = Foundation.Enums.AlertSeverity
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), React (val), SystemBanner (val), AlertSeverity (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "CommonUI.Messages.Response.PageError",
        description = "Feature.Toast.NetworkingError.SomethingIsWrong",
        retry = "InGame.CommonUI.Button.Retry",
    })
    return React.createElement(
        SystemBanner,
        {
            severity = AlertSeverity.Error,
            title = v1.title,
            description = v1.description,
            actions = {
                {
                    text = v1.retry,
                    variant = ButtonVariant.Standard,
                    onActivated = a1.refresh,
                },
            },
        }
    )
end)