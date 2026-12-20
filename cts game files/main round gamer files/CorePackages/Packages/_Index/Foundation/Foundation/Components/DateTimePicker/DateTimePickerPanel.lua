-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.DateTimePickerPanel
-- Decompile time: 3.99 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeCalendarConstants = require(script.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeLayoutUtilities = require(script.Parent.Utilities.DateTimeLayoutUtilities)
local Button = require(Foundation.Components.Button)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local Divider = require(Foundation.Components.Divider)
local Translator = require(Foundation.Utility.Localization.Translator)
local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), useScaledValue (val), DateTimeLayoutUtilities (val), React (val), Button (val)
    -- upvalues: Translator (val), ButtonVariant (val), View (val), DateTimeCalendarConstants (val), Divider (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useScaledValue(DateTimeLayoutUtilities.PANE_WIDTH)
    local v4 = useScaledValue(DateTimeLayoutUtilities.CALENDAR_WIDTH)
    local v5 = useScaledValue(DateTimeLayoutUtilities.TIME_LIST_WIDTH)
    local v6 = React.createElement(
        Button,
        {
            LayoutOrder = 2,
            isDisabled = a1.isApplyButtonDisabled,
            onActivated = a1.onApply,
            testId = ("%*--apply-button"):format(a1.testId),
            text = Translator:FormatByKey("CommonUI.Controls.Action.Apply"),
            variant = ButtonVariant.Emphasis,
        }
    )
    local v7 = React.createElement(
        Button,
        {
            LayoutOrder = 3,
            onActivated = a1.onCancel,
            testId = ("%*--cancel-button"):format(a1.testId),
            text = Translator:FormatByKey("CommonUI.Controls.Action.Cancel"),
            variant = ButtonVariant.Standard,
        }
    )
    local v8 = if not a1.isSectioned then "padding-top-large" else "padding-x-large padding-y-large"
    local v9 = if not a1.showReset or not a1.onReset then
        React.createElement(
            View,
            {LayoutOrder = 3, tag = ("row flex-fill gap-small size-full-0 auto-y %*"):format(v8)},
            {ApplyButton = v6, CancelButton = v7}
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = ("row align-y-center gap-small size-full-0 auto-y %*"):format(v8)},
            {
                ResetButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        isDisabled = a1.isResetButtonDisabled,
                        onActivated = a1.onReset,
                        testId = ("%*--reset-button"):format(a1.testId),
                        text = Translator:FormatByKey("CommonUI.Controls.Action.ResetAll"),
                        variant = ButtonVariant.Utility,
                    }
                ),
                PrimaryActions = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "row align-x-right grow gap-small auto-y"},
                    {ApplyButton = v6, CancelButton = v7}
                ),
            }
        )
    local v10 = 2 * v3 + 3 * v2.Padding.Large
    local contentWidth = (DateTimeLayoutUtilities.computeSingleWithTimeLayout(v4, v5, v2, DateTimeCalendarConstants.NUM_CALENDAR_GRID_ROWS)).contentWidth
    local v11 = if a1.sectionedLayout ~= "dual" then
        if a1.sectionedLayout ~= "singleWithTime" then nil else contentWidth
    else
        v10
    local v12 = a1.isSectioned == true and a1.sectionedLayout ~= nil

    return React.createElement(
        View,
        {
            Size = if not v11 then nil else UDim2.fromOffset(v11, 0),
            tag = {
                col = true,
                ["bg-surface-200"] = true,
                ["stroke-default"] = true,
                ["radius-large"] = true,
                ["auto-y"] = v12,
                ["auto-xy"] = not v12,
                clip = v1,
                ["padding-large"] = not v1,
            },
        },
        {
            Content = a1.children,
            ActionsDivider = if not a1.isSectioned then nil else React.createElement(
                Divider,
                {LayoutOrder = 2}
            ),
            Actions = v9,
        }
    )
end