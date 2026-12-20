-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Reframe.ReframePanelView
-- Decompile time: 13.86 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local HeaderBar = Foundation.HeaderBar
local IconButton = Foundation.IconButton
local OptionSelectorGroup = Foundation.OptionSelectorGroup
local ScrollView = Foundation.ScrollView
local SegmentedControl = Foundation.SegmentedControl
local Skeleton = Foundation.Skeleton
local Slider = Foundation.Slider
local Text = Foundation.Text
local Toggle = Foundation.Toggle
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputPlacement = Foundation.Enums.InputPlacement
local InputSize = Foundation.Enums.InputSize
local OptionSelectorGroupSize = Foundation.Enums.OptionSelectorGroupSize
local Orientation = Foundation.Enums.Orientation
local Radius = Foundation.Enums.Radius
local SegmentedControlVariant = Foundation.Enums.SegmentedControlVariant
local Visibility = Foundation.Enums.Visibility
local useTokens = Foundation.Hooks.useTokens
local u49 = NumberRange.new(0, 1)

local function SectionHeading(a1) -- Line: 103; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            tag = "auto-xy text-title-medium content-emphasis",
            LayoutOrder = a1.layoutOrder,
            Text = a1.text,
        }
    )
end

return function(a1)
    -- Line: 111
    -- upvalues: useTokens (val), React (val), View (val), HeaderBar (val), IconButton (val), BuilderIcons (val)
    -- upvalues: InputSize (val), ButtonVariant (val), Text (val), Button (val), SectionHeading (val)
    -- upvalues: SegmentedControl (val), SegmentedControlVariant (val), FillBehavior (val), OptionSelectorGroup (val)
    -- upvalues: Orientation (val), OptionSelectorGroupSize (val), Slider (val), u49 (val), Visibility (val)
    -- upvalues: Toggle (val), InputPlacement (val), Skeleton (val), Radius (val), ScrollView (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local strings = a1.strings
    local v3, u8 = React.useState(0)
    local useCallback = React.useCallback
    local v4 = {a1.selectedMode, a1.onModeSelected}
    local v5 = useCallback(
        function(a1_2) -- Line: 119; upvalues: a1 (val), u8 (val); types: a1_2: string?
            if a1_2 ~= nil and a1_2 ~= a1.selectedMode then
                a1.onModeSelected(a1_2)
                return
            end

            u8(function(a1) -- Line: 121; types: a1: number
                return a1 + 1
            end)
        end,
        v4
    )

    if a1.status ~= "failed" then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y",
                padding = {
                    left = UDim.new(0, v2.Padding.XLarge - v2.Padding.Medium),
                    right = UDim.new(0, v2.Padding.XLarge - v2.Padding.Medium),
                },
            },
            {
                Bar = React.createElement(
                    HeaderBar.Root,
                    {hasBackground = false},
                    {
                        Leading = React.createElement(
                            HeaderBar.Leading,
                            nil,
                            {
                                Row = React.createElement(
                                    View,
                                    {tag = "row align-y-center gap-small auto-xy"},
                                    {
                                        Back = React.createElement(
                                            IconButton,
                                            {
                                                LayoutOrder = 1,
                                                testId = "moments-reframe-back",
                                                icon = BuilderIcons.Icon.ChevronLargeLeft,
                                                size = InputSize.Medium,
                                                variant = ButtonVariant.Utility,
                                                onActivated = a1.onBack,
                                            }
                                        ),
                                        Title = React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 2,
                                                tag = "auto-xy text-heading-small content-emphasis",
                                                Text = strings.title,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                        Trailing = if a1.status ~= "ready" then
                            nil
                        else
                            React.createElement(
                                HeaderBar.Trailing,
                                nil,
                                {
                                    Save = React.createElement(
                                        Button,
                                        {
                                            testId = "moments-reframe-save",
                                            text = strings.save,
                                            variant = ButtonVariant.Utility,
                                            size = InputSize.Medium,
                                            onActivated = a1.onSave,
                                        }
                                    ),
                                }
                            ),
                    }
                ),
            }
        )
    else
        v1 = nil
    end

    v4 = {}

    for i, j in a1.crops do
        table.insert(
            v4,
            {id = j.id, text = j.label}
        )
    end

    local createElement_9 = React.createElement
    local v6 = {
        Heading = React.createElement(
            SectionHeading,
            {layoutOrder = 1, text = strings.cropHeading}
        ),
    }
    local createElement_11 = React.createElement
    local v7 = {
        Segments = React.createElement(
            SegmentedControl,
            {
                isCircular = true,
                testId = "moments-reframe-crop",
                segments = v4,
                value = a1.selectedCrop,
                onActivated = function(a1_2) -- Line: 190; upvalues: a1 (val)
                    a1.onCropSelected((tostring(a1_2)))
                end,
                size = InputSize.Medium,
                variant = SegmentedControlVariant.Stroke,
                fillBehavior = FillBehavior.Fill,
            }
        ),
    }
    v6.Control = createElement_11(
        View,
        {LayoutOrder = 2, tag = "size-full-0 auto-y"},
        v7
    )
    local v8 = createElement_9(
        View,
        {LayoutOrder = 1, tag = "col gap-small size-full-0 auto-y"},
        v6
    )
    local v9 = {}
    local v10 = nil

    for k, n in a1.modes, nil, v10 do
        v7 = "Mode_" .. n.id
        v9[v7] = (React.createElement(
            OptionSelectorGroup.Item,
            {
                LayoutOrder = k,
                value = n.id,
                label = n.label,
                icon = n.icon,
                isDisabled = n.isDisabled,
                testId = "moments-reframe-mode-" .. n.id,
            }
        ))
    end

    local v11 = {
        Heading = React.createElement(
            SectionHeading,
            {layoutOrder = 1, text = strings.cameraHeading}
        ),
    }
    v6 = "Modes_" .. v3
    v11[v6] = (React.createElement(
        OptionSelectorGroup.Root,
        {
            LayoutOrder = 2,
            testId = "moments-reframe-modes",
            value = a1.selectedMode,
            onValueChanged = v5,
            orientation = Orientation.Vertical,
            size = OptionSelectorGroupSize.XSmall,
        },
        v9
    ))
    v6 = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
        v11
    )

    if not a1.showAdjustments then
        v10 = nil
    else
        v10 = React.createElement(
            View,
            {LayoutOrder = 3, tag = "col gap-small size-full-0 auto-y"},
            {
                Heading = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "row flex-x-between align-y-center gap-small size-full-0 auto-y",
                    },
                    {
                        Title = React.createElement(
                            SectionHeading,
                            {layoutOrder = 1, text = strings.adjustHeading}
                        ),
                        Reset = if not a1.showReset then
                            nil
                        else
                            React.createElement(
                                Button,
                                {
                                    LayoutOrder = 2,
                                    testId = "moments-reframe-reset",
                                    text = strings.reset,
                                    icon = BuilderIcons.Icon.ArrowSpinCounterClockwise,
                                    variant = ButtonVariant.Utility,
                                    size = InputSize.XSmall,
                                    onActivated = a1.onReset,
                                }
                            ),
                    }
                ),
                Distance = if not a1.showDistance then
                    nil
                else
                    React.createElement(
                        View,
                        {LayoutOrder = 2, tag = "col gap-xxsmall size-full-0 auto-y"},
                        {
                            Label = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "auto-xy text-title-small content-default",
                                    Text = strings.distance,
                                }
                            ),
                            Row = React.createElement(
                                View,
                                {
                                    LayoutOrder = 2,
                                    tag = "row align-y-center gap-small size-full-0 auto-y",
                                },
                                {
                                    Close = React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = 1,
                                            tag = "auto-xy text-caption-small content-default",
                                            Text = strings.distanceClose,
                                        }
                                    ),
                                    SliderSlot = React.createElement(
                                        View,
                                        {LayoutOrder = 2, tag = "grow auto-y"},
                                        {
                                            Slider = React.createElement(
                                                Slider,
                                                {
                                                    step = 0.01,
                                                    testId = "moments-reframe-distance",
                                                    value = a1.distance,
                                                    range = u49,
                                                    knobVisibility = Visibility.Always,
                                                    onValueChanged = a1.onDistanceChanged,
                                                }
                                            ),
                                        }
                                    ),
                                    Far = React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = 3,
                                            tag = "auto-xy text-caption-small content-default",
                                            Text = strings.distanceFar,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                Reverse = if not a1.showReverse then
                    nil
                else
                    React.createElement(
                        Toggle,
                        {
                            LayoutOrder = 3,
                            testId = "moments-reframe-reverse",
                            label = strings.reverseDirection,
                            isChecked = a1.isReversed,
                            onActivated = a1.onReverseChanged,
                            size = InputSize.Small,
                            placement = InputPlacement.End,
                        }
                    ),
            }
        )
    end

    local v12 = {}

    if a1.status == "loading" then
        v12.Loading = React.createElement(
            View,
            {
                LayoutOrder = 1,
                testId = "moments-reframe-loading",
                Size = UDim2.new(1, 0, 0, 96),
            },
            {
                Skeleton = React.createElement(
                    Skeleton,
                    {radius = Radius.Medium}
                ),
            }
        )
    elseif a1.status == "ready" then
        v12.Sections = React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-xxlarge size-full-0 auto-y"},
            {Crop = v8, Camera = v6, Adjust = v10}
        )
    end

    return React.createElement(
        View,
        {
            tag = "col size-full bg-surface-100",
            testId = "moments-reframe-panel",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Header = v1,
            Scroll = React.createElement(
                ScrollView,
                {
                    LayoutOrder = 2,
                    tag = "size-full",
                    flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
                    layout = {FillDirection = Enum.FillDirection.Vertical},
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromScale(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                },
                {
                    Content = React.createElement(
                        View,
                        {
                            tag = "col size-full-0 auto-y",
                            padding = {
                                top = UDim.new(0, v2.Padding.XSmall),
                                bottom = UDim.new(0, v2.Padding.XLarge),
                                left = UDim.new(0, v2.Padding.XLarge),
                                right = UDim.new(0, v2.Padding.XLarge),
                            },
                        },
                        v12
                    ),
                }
            ),
        }
    )
end