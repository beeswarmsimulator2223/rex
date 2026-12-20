-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.ErrorModals.UsernameInsufficientFundsModal
-- Decompile time: 3.13 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local Localization = require(Parent.Localization)
local TextKeys = require(EditProfile.Common.TextKeys)
local FFlagEditProfileFixFocusNavigation = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useLocalization = Localization.Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u47 = utf8.char(57346)

return function(a1)
    -- Line: 23
    -- upvalues: useScreenSize (val), useLocalization (val), TextKeys (val), u47 (val), AppPage (val)
    -- upvalues: FFlagEditProfileFixFocusNavigation (val), FocusNavigatorWrapper (val), React (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = useLocalization({
        cancelButtonText = TextKeys.CancelButtonText,
        buy = TextKeys.Buy,
        insufficientFunds = TextKeys.InsufficientFunds,
        message = {
            TextKeys.InsufficientFundsMessage,
            icon = u47,
            rbx = a1.navigation.getParam("robux"),
        },
    })

    local function onClose() -- Line: 33; upvalues: a1 (val)
        a1.navigation.goBack()
    end

    local function v3() -- Line: 37; upvalues: a1 (val), AppPage (upval)
        a1.navigation.navigate(AppPage.PurchaseRobux)
    end

    if not FFlagEditProfileFixFocusNavigation then
        return React.createElement(
            InteractiveAlert,
            {
                screenSize = v1,
                title = v2.insufficientFunds,
                bodyText = v2.message,
                buttonStackInfo = {
                    buttons = {
                        {
                            buttonType = ButtonType.Secondary,
                            props = {onActivated = onClose, text = v2.cancelButtonText},
                        },
                        {
                            buttonType = ButtonType.PrimarySystem,
                            props = {onActivated = v3, text = v2.buy},
                        },
                    },
                },
            }
        )
    end

    return FocusNavigatorWrapper(
        {onClose = onClose},
        {
            React.createElement(
                InteractiveAlert,
                {
                    screenSize = v1,
                    title = v2.insufficientFunds,
                    bodyText = v2.message,
                    buttonStackInfo = {
                        buttons = {
                            {
                                buttonType = ButtonType.Secondary,
                                props = {onActivated = onClose, text = v2.cancelButtonText},
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {onActivated = v3, text = v2.buy},
                            },
                        },
                    },
                }
            ),
        }
    )
end