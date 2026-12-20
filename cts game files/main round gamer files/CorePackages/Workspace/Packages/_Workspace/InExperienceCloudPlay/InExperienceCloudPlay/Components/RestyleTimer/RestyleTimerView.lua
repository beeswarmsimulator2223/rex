-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Components.RestyleTimer.RestyleTimerView
-- Decompile time: 10.42 ms

local Parent = script:FindFirstAncestor("InExperienceCloudPlay").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local InputSize = Foundation.Enums.InputSize
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Text = Foundation.Text
local Toggle = Foundation.Toggle
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), useScaledValue (val), React (val), Popover (val), View (val), Text (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val), Toggle (val), InputSize (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Popover.Root,
        {testId = "restyle-timer-popover", isOpen = a1.isPopoverOpen},
        {
            Anchor = React.createElement(
                Popover.Anchor,
                {LayoutOrder = a1.layoutOrder},
                {
                    Chip = React.createElement(
                        View,
                        {
                            tag = "row align-y-center gap-xsmall auto-x padding-x-medium radius-circle bg-over-media-0",
                            testId = "restyle-timer",
                            Size = UDim2.fromOffset(0, a1.buttonSize),
                            onActivated = a1.onChipActivated,
                            onAbsoluteSizeChanged = a1.onAreaChanged,
                            onAbsolutePositionChanged = a1.onAreaChanged,
                        },
                        {
                            Label = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-label-small content-emphasis",
                                    LayoutOrder = 1,
                                    Text = a1.text.restyle,
                                }
                            ),
                            TimeLeft = if not a1.timeLeft then
                                nil
                            else
                                React.createElement(
                                    View,
                                    {tag = "auto-xy", LayoutOrder = 2},
                                    {
                                        Sizer = React.createElement(
                                            Text,
                                            {
                                                tag = "auto-xy text-label-small",
                                                testId = "restyle-timer--time-sizer",
                                                Text = string.gsub(a1.timeLeft, "%d", "0"),
                                                textStyle = {Transparency = 1, Color3 = v1.Color.Content.Muted.Color3},
                                            }
                                        ),
                                        Value = React.createElement(
                                            Text,
                                            {
                                                tag = "size-full text-label-small text-align-x-right content-muted",
                                                testId = "restyle-timer--time",
                                                Text = a1.timeLeft,
                                            }
                                        ),
                                    }
                                ),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Popover.Content,
                {
                    hasArrow = false,
                    side = {position = PopoverSide.Bottom, offset = v1.Size.Size_300},
                    align = PopoverAlign.Start,
                    backgroundStyle = v1.Color.Surface.Surface_200,
                    onPressedOutside = a1.onPopoverClosed,
                },
                {
                    Body = React.createElement(
                        View,
                        {
                            tag = "col gap-small auto-y padding-medium stroke-standard stroke-default radius-medium",
                            Size = UDim2.fromOffset(useScaledValue(233), 0),
                        },
                        {
                            Description = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
                                    LayoutOrder = 1,
                                    Text = a1.text.description,
                                }
                            ),
                            TimeLeft = if not a1.timeLeft then
                                nil
                            else
                                React.createElement(
                                    View,
                                    {
                                        tag = "row flex-x-between align-y-center size-full-0 auto-y padding-medium radius-medium bg-shift-100",
                                        LayoutOrder = 2,
                                    },
                                    {
                                        Label = React.createElement(
                                            Text,
                                            {
                                                tag = "auto-xy text-label-small content-default",
                                                LayoutOrder = 1,
                                                Text = a1.text.timeLeft,
                                            }
                                        ),
                                        Value = React.createElement(
                                            Text,
                                            {
                                                tag = "auto-xy text-label-medium content-default",
                                                LayoutOrder = 2,
                                                Text = a1.timeLeft,
                                            }
                                        ),
                                    }
                                ),
                            Restyle = React.createElement(
                                View,
                                {
                                    tag = "row flex-x-between align-y-center size-full-0 auto-y padding-medium radius-medium bg-shift-100",
                                    LayoutOrder = 3,
                                },
                                {
                                    Label = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-label-small content-default",
                                            LayoutOrder = 1,
                                            Text = a1.text.restyle,
                                        }
                                    ),
                                    Toggle = React.createElement(
                                        Toggle,
                                        {
                                            label = "",
                                            LayoutOrder = 2,
                                            testId = "restyle-timer-toggle",
                                            size = InputSize.XSmall,
                                            isChecked = a1.isRestyleEnabled,
                                            onActivated = a1.onRestyleToggled,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end