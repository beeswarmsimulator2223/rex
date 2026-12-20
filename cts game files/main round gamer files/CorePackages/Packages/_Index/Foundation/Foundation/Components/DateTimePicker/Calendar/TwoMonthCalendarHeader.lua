-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.TwoMonthCalendarHeader
-- Decompile time: 2.61 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon = BuilderIcons.Icon

require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)

local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local IconButton = require(Foundation.Components.IconButton)
local InputSize = require(Foundation.Enums.InputSize)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), View (val), IconButton (val), Icon (val), InputSize (val), ButtonVariant (val), Text (val)
    -- upvalues: DateTimeUtilities (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "row align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-medium",
        },
        {
            PreviousMonthButton = React.createElement(
                IconButton,
                {
                    isCircular = false,
                    LayoutOrder = 1,
                    icon = Icon.ChevronSmallLeft,
                    onActivated = a1.onPreviousMonth,
                    size = InputSize.Small,
                    testId = ("%*--previous-month-button"):format(a1.testId),
                    variant = ButtonVariant.Utility,
                }
            ),
            FirstMonthLabel = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "grow auto-y text-title-small text-align-x-center",
                    testId = ("%*--first-month-label"):format(a1.testId),
                    Text = ("%* %*"):format(DateTimeUtilities.monthMap[a1.currViewDate.month], a1.currViewDate.year),
                }
            ),
            SecondMonthLabel = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    tag = "grow auto-y text-title-small text-align-x-center",
                    testId = ("%*--second-month-label"):format(a1.testId),
                    Text = ("%* %*"):format(DateTimeUtilities.monthMap[a1.secondMonth], a1.secondYear),
                }
            ),
            NextMonthButton = React.createElement(
                IconButton,
                {
                    isCircular = false,
                    LayoutOrder = 4,
                    icon = Icon.ChevronSmallRight,
                    onActivated = a1.onNextMonth,
                    size = InputSize.Small,
                    testId = ("%*--next-month-button"):format(a1.testId),
                    variant = ButtonVariant.Utility,
                }
            ),
        }
    )
end