-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.TextFeedbackReasonDialog
-- Decompile time: 2.47 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local useLocalization = Localization.Hooks.useLocalization
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local u23 = {
    title = "Feature.Moments.Title.GenerateTextFeedbackReason",
    notHelpful = "Feature.Moments.Action.GenerateTextFeedbackNotHelpful",
    policy = "Feature.Moments.Action.GenerateTextFeedbackPolicy",
}

return function(a1)
    -- Line: 33
    -- upvalues: useCreationFlowStrings (val), useLocalization (val), u23 (val), React (val), Dialog (val)
    -- upvalues: Foundation (val), Text (val)
    -- types: a1: table
    local v1 = useCreationFlowStrings()
    local v2 = useLocalization(u23)

    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            size = Foundation.Enums.DialogSize.Small,
        },
        {
            DialogTitle = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                    Text = v2.title,
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    orientation = Foundation.Enums.Orientation.Vertical,
                    actions = {
                        {
                            text = v2.notHelpful,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onNotHelpful,
                        },
                        {
                            text = v2.policy,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onPolicyViolation,
                        },
                        {
                            text = v1.GeneralCtaCancel,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onDismiss,
                        },
                    },
                }
            ),
        }
    )
end