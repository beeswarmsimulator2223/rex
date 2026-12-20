-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.TextFilteredDialog
-- Decompile time: 1.35 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

return function(a1)
    -- Line: 18
    -- upvalues: useCreationFlowStrings (val), React (val), Dialog (val), Foundation (val)
    -- types: a1: table
    local v1 = useCreationFlowStrings()
    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, size = Foundation.Enums.DialogSize.Medium},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.StayFriendlyModeration}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = v1.CommunityStandardsText}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.GeneralCtaOk,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                    },
                }
            ),
        }
    )
end