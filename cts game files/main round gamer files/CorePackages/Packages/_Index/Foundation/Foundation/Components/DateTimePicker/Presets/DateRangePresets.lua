-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Presets.DateRangePresets
-- Decompile time: 3.30 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DateTimeEqualityUtilities = require(script.Parent.Parent.Utilities.DateTimeEqualityUtilities)
local DateTimePickerDateRangePreset = require(Foundation.Enums.DateTimePickerDateRangePreset)
local DateTimePresetRangesUtilities = require(script.Parent.Parent.Utilities.DateTimePresetRangesUtilities)

require(script.Parent.Parent.DateTimeUtilities)

local ChipGroup = require(Foundation.Components.ChipGroup)
local ChipSize = require(Foundation.Enums.ChipSize)
local Translator = require(Foundation.Utility.Localization.Translator)
local u46 = {
    DateTimePickerDateRangePreset.Today,
    DateTimePickerDateRangePreset.ThisWeek,
    DateTimePickerDateRangePreset.LastWeek,
    DateTimePickerDateRangePreset.ThisMonth,
    DateTimePickerDateRangePreset.ThisYear,
    DateTimePickerDateRangePreset.LastYear,
}

local function buildPresetChip(a1, a2, a3, a4, a5)
    -- Line: 39
    -- upvalues: DateTimePresetRangesUtilities (val), DateTimeEqualityUtilities (val), Translator (val)
    -- types: a2: table?, a3: userdata?, a5: function
    local u9 = DateTimePresetRangesUtilities.resolvePresetRange(a1, a3)

    if a4 and not DateTimeEqualityUtilities.isRangeWithinSelectableRange(u9, a4) then
        return nil
    end

    return {
        text = Translator:FormatByKey((("CommonUI.Controls.Label.%*"):format(a1))),
        isChecked = DateTimeEqualityUtilities.areDatesSameDayAsRange(a2, u9),
        onActivated = function() -- Line: 56; upvalues: a5 (val), u9 (val)
            a5(u9)
        end,
    }
end

return function(a1)
    -- Line: 62
    -- upvalues: React (val), u46 (val), buildPresetChip (val), ChipGroup (val), ChipSize (val)
    -- types: a1: table
    return React.createElement(
        ChipGroup,
        {
            chips = React.useMemo(
                function() -- Line: 63; upvalues: u46 (upval), buildPresetChip (upval), a1 (val)
                    local v1
                    local v2 = {}
                    local v3 = #u46

                    for i = 1, v3 do
                        v1 = buildPresetChip(u46[i], a1.selectedDates, a1.referenceDate, a1.selectableDateRange, a1.onPresetSelected)

                        if v1 then
                            table.insert(v2, v1)
                        end
                    end

                    return v2
                end,
                {
                    a1.selectedDates,
                    a1.referenceDate,
                    a1.onPresetSelected,
                    a1.selectableDateRange,
                }
            ),
            LayoutOrder = a1.LayoutOrder,
            size = ChipSize.Small,
            testId = a1.testId,
        }
    )
end