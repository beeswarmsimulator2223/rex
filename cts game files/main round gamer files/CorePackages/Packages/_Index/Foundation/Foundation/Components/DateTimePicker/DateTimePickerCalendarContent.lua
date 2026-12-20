-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.DateTimePickerCalendarContent
-- Decompile time: 2.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(script.Parent.DateTimeUtilities)

local SingleMonthCalendar = require(script.Parent.Calendar.SingleMonthCalendar)
local DateTimePickerVariant = require(Foundation.Enums.DateTimePickerVariant)
local Divider = require(Foundation.Components.Divider)
local View = require(Foundation.Components.View)

return function(a1)
    -- Line: 35
    -- upvalues: DateTimePickerVariant (val), React (val), View (val), Divider (val), SingleMonthCalendar (val)
    -- types: a1: table
    local v1 = ("%*--calendar"):format(a1.testId)

    if a1.variant == DateTimePickerVariant.DualWithPresets then
        return React.createElement(
            View,
            {tag = "col size-full-0 auto-y"},
            {
                Calendar = React.createElement(
                    require(script.Parent.Calendar.TwoMonthCalendar),
                    {
                        LayoutOrder = 1,
                        onDayActivated = a1.onDayActivated,
                        referenceDate = a1.referenceDate,
                        selectableDateRange = a1.selectableDateRange,
                        selectedDates = a1.selectedDates,
                        testId = v1,
                        viewAnchorDate = a1.viewAnchorDate,
                    }
                ),
                PresetsDivider = React.createElement(
                    Divider,
                    {LayoutOrder = 2}
                ),
                PresetsBar = React.createElement(
                    View,
                    {LayoutOrder = 3, tag = "row size-full-0 auto-y padding-x-large padding-y-medium"},
                    {
                        Presets = React.createElement(
                            require(script.Parent.Presets.DateRangePresets),
                            {
                                LayoutOrder = 1,
                                onPresetSelected = a1.onPresetSelected,
                                referenceDate = a1.referenceDate,
                                selectableDateRange = a1.selectableDateRange,
                                selectedDates = a1.selectedDates,
                                testId = ("%*--presets"):format(v1),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        SingleMonthCalendar,
        {
            LayoutOrder = 1,
            isDateRange = a1.variant == DateTimePickerVariant.Dual,
            onSelectedDateChanged = a1.onSelectedDatesChanged,
            referenceDate = a1.referenceDate,
            selectableDateRange = a1.selectableDateRange,
            selectedDates = a1.selectedDates,
            showTimeList = a1.variant == DateTimePickerVariant.SingleWithTime,
            testId = v1,
            viewAnchorDate = a1.viewAnchorDate,
        }
    )
end