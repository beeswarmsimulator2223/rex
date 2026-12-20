-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Components.UnableToJoinExperienceModal.UnableToJoinExperienceModal
-- Decompile time: 2.11 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Localization = require(Parent.Localization)
local TextKeys = require(SocialExperienceJoin.Common.TextKeys)
local useLocalization = Localization.Hooks.useLocalization
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), TextKeys (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useLocalization({
        titleText = TextKeys.UnableToJoin,
        bodyText = {TextKeys.NoExperienceAccess, name = a1.userPrimaryName},
        confirmButtonText = TextKeys.ViewDetails,
        cancelButtonText = TextKeys.Cancel,
    })
    return React.createElement(
        InteractiveAlert,
        {
            screenSize = a1.screenSize,
            title = v1.titleText,
            bodyText = v1.bodyText,
            buttonStackInfo = {
                buttons = {
                    {props = {text = v1.cancelButtonText, onActivated = a1.cancel}},
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            text = v1.confirmButtonText,
                            onActivated = a1.openGameDetailsPeekView,
                        },
                    },
                },
            },
        }
    )
end