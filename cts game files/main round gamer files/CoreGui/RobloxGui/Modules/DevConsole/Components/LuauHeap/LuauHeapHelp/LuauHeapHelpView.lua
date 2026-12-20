-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapHelp.LuauHeapHelpView
-- Decompile time: 3.43 ms

local Packages = game:GetService("CorePackages").Packages
local React = require(Packages.React)
local Foundation = require(Packages.Foundation)

return function(a1) -- Line: 22; upvalues: React (val), Foundation (val); types: a1: table
    local v1 = React.createElement(
        Foundation.IconButton,
        {
            testId = "--luau-heap-help-button",
            icon = Foundation.Enums.IconName.CircleI,
            size = Foundation.Enums.InputSize.XSmall,
            variant = Foundation.Enums.ButtonVariant.Utility,
            onActivated = a1.onToggle,
            ref = a1.anchorRef,
        }
    )
    return React.createElement(
        Foundation.Popover.Root,
        {testId = "--luau-heap-help", isOpen = a1.isOpen},
        {
            Trigger = if not a1.isOpen then
                React.createElement(
                    Foundation.Tooltip,
                    {
                        testId = "--luau-heap-help-tooltip",
                        title = ("About %*"):format(a1.title),
                        side = Foundation.Enums.PopoverSide.Bottom,
                        align = Foundation.Enums.PopoverAlign.End,
                    },
                    {Button = v1}
                )
            else
                v1,
            Anchor = React.createElement(
                Foundation.Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Foundation.Popover.Content,
                {
                    hasArrow = false,
                    side = Foundation.Enums.PopoverSide.Bottom,
                    align = Foundation.Enums.PopoverAlign.End,
                    onPressedOutside = a1.onClose,
                    ref = a1.focusRef,
                },
                {
                    Body = React.createElement(
                        Foundation.View,
                        {
                            tag = "col gap-small auto-y padding-medium",
                            Size = UDim2.fromOffset(a1.width, 0),
                        },
                        {
                            Header = React.createElement(
                                Foundation.View,
                                {
                                    tag = "row align-y-center gap-small size-full-0 auto-y",
                                    LayoutOrder = 1,
                                },
                                {
                                    Title = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "fill size-0-0 auto-y text-label-small text-wrap text-align-x-left content-default",
                                            LayoutOrder = 1,
                                            Text = a1.title,
                                        }
                                    ),
                                    Close = if not a1.showClose then
                                        nil
                                    else
                                        React.createElement(
                                            Foundation.IconButton,
                                            {
                                                LayoutOrder = 2,
                                                testId = "--luau-heap-help-close",
                                                icon = Foundation.Enums.IconName.X,
                                                size = Foundation.Enums.InputSize.XSmall,
                                                variant = Foundation.Enums.ButtonVariant.Utility,
                                                onActivated = a1.onClose,
                                            }
                                        ),
                                }
                            ),
                            Explanation = React.createElement(
                                Foundation.ScrollView,
                                {
                                    LayoutOrder = 2,
                                    testId = "--luau-heap-help-explanation",
                                    Size = UDim2.new(1, 0, 0, a1.textHeight),
                                    scroll = {
                                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                        CanvasSize = UDim2.fromOffset(0, a1.contentHeight),
                                        ScrollingDirection = Enum.ScrollingDirection.Y,
                                    },
                                    selection = {Selectable = true},
                                    scrollingFrameRef = a1.scrollRef,
                                    layout = {
                                        FillDirection = Enum.FillDirection.Vertical,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                    },
                                },
                                {
                                    Text = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top content-default",
                                            Text = a1.text,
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