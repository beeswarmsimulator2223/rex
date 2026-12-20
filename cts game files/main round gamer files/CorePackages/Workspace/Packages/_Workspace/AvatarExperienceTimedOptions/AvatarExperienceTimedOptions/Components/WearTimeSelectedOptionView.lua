-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeSelectedOptionView
-- Decompile time: 6.10 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local Popover = Foundation.Popover
local View = Foundation.View
local Text = Foundation.Text
local Enums = Foundation.Enums
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local NumberLocalization = Localization.NumberLocalization
local WearTimeList = require(script.Parent.WearTimeList)

require(script.Parent.useWearTimeSelectedOptionViewModel)

local useWearTimePopoverFocusNavigationBindings = require(script.Parent.useWearTimePopoverFocusNavigationBindings)

return function(a1)
    -- Line: 21
    -- upvalues: React (val), useWearTimePopoverFocusNavigationBindings (val), View (val), Foundation (val), Enums (val)
    -- upvalues: Text (val), NumberLocalization (val), Popover (val), PopoverAlign (val), PopoverSide (val)
    -- upvalues: WearTimeList (val)
    local tokens = a1.tokens
    local useCallback = React.useCallback
    local v1 = {a1.setIsOpen}
    local v2 = useWearTimePopoverFocusNavigationBindings(
        useCallback(
            function() -- Line: 24; upvalues: a1 (val)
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
        BackgroundTransparency = 1,
        ref = a1.anchorRef,
    }

    v3[React.Event.Activated] = function() -- Line: 39; upvalues: a1 (val)
        a1.setIsOpen(not a1.isOpen)
    end

    local v4 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        TopRow = React.createElement(
            View,
            {tag = "row align-y-center gap-xsmall auto-xy padding-top-xxsmall", LayoutOrder = 1},
            {
                RobuxIcon = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = Enums.IconName.Robux,
                        variant = Enums.IconVariant.Filled,
                        size = Enums.IconSize.Small,
                        style = tokens.Color.Content.Emphasis,
                    }
                ),
                PriceLabel = React.createElement(
                    Text,
                    {
                        tag = "auto-xy",
                        LayoutOrder = 2,
                        Text = NumberLocalization.localize(a1.price, a1.localization:GetLocale()),
                        textStyle = tokens.Color.Content.Emphasis,
                        fontStyle = {
                            Font = tokens.Typography.TitleSmall.Font,
                            FontSize = tokens.FontSize.FontSize_400,
                        },
                    }
                ),
                ChevronIcon = if a1.disableOptionSelection then
                    nil
                else
                    React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 3,
                            name = Enums.IconName.ChevronLargeDown,
                            variant = Enums.IconVariant.Regular,
                            size = Enums.IconSize.Small,
                            style = tokens.Color.Content.Emphasis,
                        }
                    ),
            }
        ),
    }
    local subLabelText = a1.subLabelText
        and React.createElement(
            Text,
            {
                tag = "auto-xy padding-top-xxsmall",
                LayoutOrder = 2,
                Text = a1.subLabelText,
                textStyle = tokens.Color.Content.Muted,
                fontStyle = {
                    Font = tokens.Typography.CaptionMedium.Font,
                    FontSize = tokens.FontSize.FontSize_300,
                },
            }
        )
    v4.SubLabel = subLabelText
    v1 = createElement("TextButton", v3, v4)

    if a1.disableOptionSelection then
        return v1
    end

    return React.createElement(
        View,
        {tag = "auto-xy"},
        {
            TriggerButton = v1,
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
                            side = PopoverSide.Top,
                            onPressedOutside = function() -- Line: 107; upvalues: a1 (val)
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