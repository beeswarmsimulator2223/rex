-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInviteAddErrorDialog
-- Decompile time: 2.78 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        action = LocalizationStrings.PRIVATE_INVITES_ADD_ERROR_ACTION,
        body = LocalizationStrings.PRIVATE_INVITES_ADD_ERROR,
        title = LocalizationStrings.PRIVATE_INVITES_ADD_ERROR_TITLE,
    })
    return React.createElement(
        Dialog.Root,
        {
            testId = "build-private-invite-add-error-dialog",
            onClose = a1.onDismiss,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        Dialog.Text,
                        {Text = v1.body}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.action,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onDismiss,
                        },
                    },
                }
            ),
        }
    )
end