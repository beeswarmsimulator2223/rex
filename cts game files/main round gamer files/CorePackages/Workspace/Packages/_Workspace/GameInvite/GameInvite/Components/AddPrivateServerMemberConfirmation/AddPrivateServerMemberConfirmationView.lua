-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.AddPrivateServerMemberConfirmation.AddPrivateServerMemberConfirmationView
-- Decompile time: 7.30 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.useAddPrivateServerMemberConfirmationViewModel)

local Dialog = Foundation.Dialog
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), React (val), Dialog (val), DialogSize (val), Text (val), ButtonVariant (val)
    local user = (useLocalization({user = "Feature.Squads.Description.User"})).user
    local v1 = a1.displayName or user
    local v2 = useLocalization({
        addAndInvite = "Feature.PrivateServers.Action.AddAndInvite",
        cancel = "CommonUI.Controls.Action.Cancel",
        somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
        title = {"Feature.PrivateServers.Label.AddPlayerToYourPrivateServer", player = v1},
        description = {"Feature.PrivateServers.Description.AddPlayerToYourPrivateServer", username = v1},
    })

    return React.createElement(
        Dialog.Root,
        {
            testId = "--game-invite-dialog-add-private-server-member",
            hasBackdrop = true,
            disablePortal = false,
            size = DialogSize.Medium,
            onClose = a1.onCancel,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {text = v2.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {LayoutOrder = 1, Text = v2.description}
                    ),
                    Error = if not a1.hasAddFailed then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                testId = "--game-invite-text-add-private-server-member-error",
                                tag = "size-full-0 auto-y text-body-medium text-wrap content-system-alert",
                                LayoutOrder = 2,
                                Text = v2.somethingWentWrong,
                            }
                        ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v2.addAndInvite,
                            variant = ButtonVariant.Emphasis,
                            isDisabled = a1.isAdding,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = v2.cancel,
                            variant = ButtonVariant.Standard,
                            isDisabled = a1.isAdding,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end