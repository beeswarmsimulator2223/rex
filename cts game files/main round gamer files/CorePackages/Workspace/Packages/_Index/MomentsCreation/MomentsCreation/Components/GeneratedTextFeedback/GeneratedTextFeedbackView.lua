-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.GeneratedTextFeedback.GeneratedTextFeedbackView
-- Decompile time: 2.61 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local TextFeedbackReasonDialog = require(MomentsCreation.Components.Dialogs.TextFeedbackReasonDialog)
local GetFFlagMomentsGeneratedTextDisclosureWrap = require(MomentsCreation.Flags.GetFFlagMomentsGeneratedTextDisclosureWrap)

return function(a1)
    -- Line: 40
    -- upvalues: GetFFlagMomentsGeneratedTextDisclosureWrap (val), React (val), View (val), Text (val), IconButton (val)
    -- upvalues: IconName (val), IconVariant (val), InputSize (val), ButtonVariant (val), TextFeedbackReasonDialog (val)
    -- types: a1: table
    if not a1.visible then
        return nil
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Feedback = React.createElement(
                View,
                {
                    tag = "col align-x-center gap-small size-full-0 auto-y",
                    LayoutOrder = a1.layoutOrder,
                },
                {
                    Disclosure = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = if not GetFFlagMomentsGeneratedTextDisclosureWrap then
                                "size-full-0 auto-y text-body-small text-align-x-center text-align-y-top content-neutral"
                            else
                                "size-full-0 auto-y text-body-small text-wrap text-align-x-center text-align-y-top content-neutral",
                            Text = a1.disclosureText,
                        }
                    ),
                    Icons = React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "row align-x-center align-y-center gap-small auto-xy"},
                        {
                            ThumbsUp = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 1,
                                    testId = "generated-text-feedback-thumbs-up",
                                    icon = if a1.selectedAction ~= "thumbs_up" then
                                        IconName.ThumbUp
                                    else
                                        {
                                            name = IconName.ThumbUp,
                                            variant = IconVariant.Filled,
                                        },
                                    onActivated = a1.onThumbsUp,
                                    size = InputSize.Small,
                                    variant = ButtonVariant.Utility,
                                }
                            ),
                            ThumbsDown = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 2,
                                    testId = "generated-text-feedback-thumbs-down",
                                    icon = if a1.selectedAction ~= "thumbs_down" then
                                        IconName.ThumbDown
                                    else
                                        {
                                            name = IconName.ThumbDown,
                                            variant = IconVariant.Filled,
                                        },
                                    onActivated = a1.onThumbsDown,
                                    size = InputSize.Small,
                                    variant = ButtonVariant.Utility,
                                }
                            ),
                        }
                    ),
                }
            ),
            ReasonDialog = if not a1.showReasonDialog then
                nil
            else
                React.createElement(
                    TextFeedbackReasonDialog,
                    {
                        onNotHelpful = a1.onNotHelpful,
                        onPolicyViolation = a1.onPolicyViolation,
                        onDismiss = a1.onDismissDialog,
                    }
                ),
        }
    )
end