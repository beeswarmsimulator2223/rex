-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Dialogs.GenerateTextOptionsDialog
-- Decompile time: 3.96 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local RadioGroup = Foundation.RadioGroup
local Text = Foundation.Text
local View = Foundation.View
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

return function(a1)
    -- Line: 34
    -- upvalues: useCreationFlowStrings (val), React (val), View (val), Text (val), RadioGroup (val), Dialog (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = useCreationFlowStrings()
    local hype, hype_2 = React.useState("hype")

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            onClose = a1.onCancel,
            size = Foundation.Enums.DialogSize.Medium,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.GenerateTextOptionsTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Layout = React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y"},
                        {
                            TonePanel = if not a1.showTone then
                                nil
                            else
                                React.createElement(
                                    View,
                                    {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1},
                                    {
                                        Heading = React.createElement(
                                            Text,
                                            {
                                                tag = "auto-xy text-title-medium content-default",
                                                LayoutOrder = 1,
                                                Text = v1.ToneHeading,
                                            }
                                        ),
                                        Radios = React.createElement(
                                            RadioGroup.Root,
                                            {LayoutOrder = 2, value = hype, onValueChanged = hype_2},
                                            {
                                                Hype = React.createElement(
                                                    RadioGroup.Item,
                                                    {value = "hype", LayoutOrder = 1, label = v1.ToneHype}
                                                ),
                                                Neutral = React.createElement(
                                                    RadioGroup.Item,
                                                    {value = "neutral", LayoutOrder = 2, label = v1.ToneNeutral}
                                                ),
                                                Cinematic = React.createElement(
                                                    RadioGroup.Item,
                                                    {value = "cinematic", LayoutOrder = 3, label = v1.ToneCinematic}
                                                ),
                                                Funny = React.createElement(
                                                    RadioGroup.Item,
                                                    {value = "funny", LayoutOrder = 4, label = v1.ToneFunny}
                                                ),
                                            }
                                        ),
                                    }
                                ),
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
                            text = v1.GenerateTextCta,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = React.useCallback(
                                function() -- Line: 38; upvalues: a1 (val), hype (val)
                                    a1.onSelect(if not a1.showTone then nil else hype)
                                end,
                                {a1.showTone, hype, a1.onSelect}
                            ),
                        },
                        {
                            text = v1.GeneralCtaCancel,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end