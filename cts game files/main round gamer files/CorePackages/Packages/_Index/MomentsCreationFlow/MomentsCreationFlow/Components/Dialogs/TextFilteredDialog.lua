-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.Dialogs.TextFilteredDialog
-- Decompile time: 1.21 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), CreationFlowContext (val), Dialog (val), Foundation (val), CreationFlowLocalization (val)
    -- types: a1: table
    local v1 = React.useContext(CreationFlowContext)
    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, size = Foundation.Enums.DialogSize.Medium},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {
                    LayoutOrder = 1,
                    text = v1.getLocalization(CreationFlowLocalization.StayFriendlyModeration),
                }
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {
                            Text = v1.getLocalization(CreationFlowLocalization.CommunityStandardsText),
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.getLocalization(CreationFlowLocalization.GeneralCtaOk),
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                    },
                }
            ),
        }
    )
end