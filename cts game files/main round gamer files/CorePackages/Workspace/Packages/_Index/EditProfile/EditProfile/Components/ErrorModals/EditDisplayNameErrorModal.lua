-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.ErrorModals.EditDisplayNameErrorModal
-- Decompile time: 1.97 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local TextKeys = require(EditProfile.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local FFlagEditProfileFixFocusNavigation = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)
local useDisplayNameText = require(EditProfile.Hooks.useDisplayNameText)
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)

return function(a1)
    -- Line: 19
    -- upvalues: useScreenSize (val), useDisplayNameText (val), useLocalization (val), TextKeys (val)
    -- upvalues: FFlagEditProfileFixFocusNavigation (val), FocusNavigatorWrapper (val), React (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = useDisplayNameText()
    local v3 = useLocalization({OK = TextKeys.OK})

    local function onClose() -- Line: 26; upvalues: a1 (val)
        a1.navigation.goBack()
    end

    if FFlagEditProfileFixFocusNavigation then
        return FocusNavigatorWrapper(
            {onClose = onClose},
            {
                React.createElement(
                    InteractiveAlert,
                    {
                        screenSize = v1,
                        title = v2.displayNameEditMessage,
                        bodyText = v2.displayNameCoolDownMessage,
                        buttonStackInfo = {
                            buttons = {
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {onActivated = onClose, text = v3.OK},
                                },
                            },
                        },
                    }
                ),
            }
        )
    end

    return React.createElement(
        InteractiveAlert,
        {
            screenSize = v1,
            title = v2.displayNameEditMessage,
            bodyText = v2.displayNameCoolDownMessage,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {onActivated = onClose, text = v3.OK},
                    },
                },
            },
        }
    )
end