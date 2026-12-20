-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInviteAddRejectedDialog
-- Decompile time: 2.26 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local PrivateInviteUserRow = require(script.Parent.PrivateInviteUserRow)
local Dialog = Foundation.Dialog
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), PrivateInviteUserRow (val), Dialog (val)
    -- upvalues: DialogSize (val), View (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        action = LocalizationStrings.PRIVATE_INVITES_ADD_ERROR_ACTION,
        title = LocalizationStrings.PRIVATE_INVITES_ADD_REJECTED_TITLE,
        unknownUser = LocalizationStrings.PRIVATE_INVITES_UNKNOWN_USER,
    })
    local v3 = {}

    for i, j in a1.rejectedUserIds do
        v1 = ("user-%*"):format(j)
        v3[v1] = (React.createElement(
            PrivateInviteUserRow,
            {userId = j, layoutOrder = i, unknownText = v2.unknownUser}
        ))
    end

    return React.createElement(
        Dialog.Root,
        {
            testId = "build-private-invite-add-rejected-dialog",
            onClose = a1.onDismiss,
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v2.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Users = React.createElement(
                        View,
                        {tag = "col gap-xsmall size-full-0 auto-y"},
                        v3
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v2.action,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onDismiss,
                        },
                    },
                }
            ),
        }
    )
end