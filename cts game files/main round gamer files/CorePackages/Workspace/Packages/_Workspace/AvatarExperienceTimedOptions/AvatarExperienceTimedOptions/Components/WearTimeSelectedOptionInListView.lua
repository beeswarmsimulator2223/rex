-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeSelectedOptionInListView
-- Decompile time: 6.46 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Popover = Foundation.Popover
local View = Foundation.View
local Text = Foundation.Text
local Enums = Foundation.Enums
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local WearTimeList = require(script.Parent.WearTimeList)

require(script.Parent.useWearTimeSelectedOptionViewModel)

local useWearTimePopoverFocusNavigationBindings = require(script.Parent.useWearTimePopoverFocusNavigationBindings)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), useWearTimePopoverFocusNavigationBindings (val), View (val), Text (val), Foundation (val)
    -- upvalues: Enums (val), Popover (val), PopoverAlign (val), PopoverSide (val), WearTimeList (val)
    local tokens = a1.tokens
    local useCallback = React.useCallback
    local v1 = {a1.setIsOpen}
    local v2 = useWearTimePopoverFocusNavigationBindings(
        useCallback(
            function() -- Line: 22; upvalues: a1 (val)
                a1.setIsOpen(false)
            end,
            v1
        ),
        a1.isOpen,
        a1.anchorRef
    )
    local createElement = React.createElement
    local v3 = {
        Text = "",
        Size = UDim2.fromScale(0, 0),
        AutomaticSize = Enum.AutomaticSize.XY,
        BorderSizePixel = 0,
        Transparency = a1.tokens.Color.Shift.Shift_200.Transparency,
        BackgroundColor3 = a1.tokens.Color.Shift.Shift_200.Color3,
        ref = a1.anchorRef,
    }

    v3[React.Event.Activated] = function() -- Line: 38; upvalues: a1 (val)
        a1.setIsOpen(not a1.isOpen)
    end

    return React.createElement(
        View,
        {tag = "auto-xy"},
        {
            TriggerButton = createElement(
                "TextButton",
                v3,
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, tokens.Radius.Circle)}
                    ),
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, tokens.Padding.XXSmall),
                        }
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, tokens.Padding.Medium),
                            PaddingRight = UDim.new(0, tokens.Padding.Medium),
                            PaddingTop = UDim.new(0, tokens.Padding.Small),
                            PaddingBottom = UDim.new(0, tokens.Padding.Small),
                        }
                    ),
                    TopRow = React.createElement(
                        View,
                        {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 1},
                        {
                            Duration = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy",
                                    LayoutOrder = 2,
                                    Text = a1.listLabelText,
                                    textStyle = tokens.Color.Content.Emphasis,
                                    fontStyle = {
                                        Font = tokens.Typography.TitleSmall.Font,
                                        FontSize = tokens.FontSize.FontSize_300,
                                    },
                                }
                            ),
                            ChevronIcon = React.createElement(
                                Foundation.Icon,
                                {
                                    LayoutOrder = 3,
                                    name = Enums.IconName.ChevronLargeDown,
                                    variant = Enums.IconVariant.Regular,
                                    size = Enums.IconSize.Small,
                                }
                            ),
                        }
                    ),
                }
            ),
            Popover = React.createElement(
                Popover.Root,
                {isOpen = a1.isOpen},
                {
                    Anchor = React.createElement(
                        Popover.Anchor,
                        {anchorRef = a1.anchorRef}
                    ),
                    Content = React.createElement(
                        Popover.Content,
                        {
                            hasArrow = false,
                            align = PopoverAlign.Start,
                            side = PopoverSide.Bottom,
                            onPressedOutside = function() -- Line: 93; upvalues: a1 (val)
                                a1.setIsOpen(false)
                            end,
                        },
                        {
                            ContentWrapper = React.createElement(
                                View,
                                {
                                    tag = "auto-y",
                                    Size = UDim2.new(0, tokens.Size.Size_2900 * 2, 0, 0),
                                    ref = v2,
                                },
                                {
                                    WearTimeList = React.createElement(
                                        WearTimeList,
                                        {
                                            options = a1.updatedOptions,
                                            selectedIndex = a1.selectedIndex,
                                            onOptionActivated = a1.handleOptionActivated,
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