-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeCalendarDayAppearanceUtilities
-- Decompile time: 5.40 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimeCalendarViewUtilities = require(script.Parent.DateTimeCalendarViewUtilities)
local DateTimePickerRangeBandRole = require(Foundation.Enums.DateTimePickerRangeBandRole)
local DateTimeRangeSelectionUtilities = require(script.Parent.DateTimeRangeSelectionUtilities)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)

local function isDaySelected(a1, a2, a3)
    -- Line: 19
    -- upvalues: DateTimeUtilities (val)
    -- types: a1: userdata, a2: table, a3: boolean
    local v1 = DateTimeUtilities.toLocalTime(a1)

    for i, j in if a3 then a2 else if a2[1] == nil then {} else {a2[1]} do
        if j.Day == v1.Day
            and j.Month == v1.Month
            and j.Year == v1.Year then
            return true
        end
    end

    return false
end

local function getRangeBand(a1, a2, a3, a4)
    -- Line: 69
    -- upvalues: DateTimeCalendarViewUtilities (val), DateTimeUtilities (val), DateTimePickerRangeBandRole (val)
    -- types: a1: userdata, a2: table, a3: boolean, a4: boolean?
    local v1 = a2[1]
    local v2 = a2[2]

    if a3 and v1 and v2 then
        local u6 = {startDate = v1, endDate = v2}
        local v3, v4 = DateTimeCalendarViewUtilities.getRangeDayBounds(u6)

        if v3 == v4 then
            return nil, nil, nil
        end

        local v5 = DateTimeUtilities.roundToStartOfDay(a1)
        local v6 = a4 ~= false

        local function fullCellBand()
            -- Line: 89
            -- upvalues: DateTimeCalendarViewUtilities (upval), a1 (val), u6 (val), DateTimePickerRangeBandRole (upval)
            return nil, nil,
                DateTimeCalendarViewUtilities.getRangeBandRadiusTag(a1, u6, DateTimePickerRangeBandRole.Full)
        end

        if v5 == v3 then
            if v6 then
                return (UDim2.fromScale(0.5, 0)), (UDim2.fromScale(0.5, 1)),
                    DateTimeCalendarViewUtilities.getRangeBandRadiusTag(a1, u6, DateTimePickerRangeBandRole.Start)
            end

            return fullCellBand()
        end

        if v5 == v4 then
            if v6 then
                return (UDim2.fromScale(0, 0)), (UDim2.fromScale(0.5, 1)),
                    DateTimeCalendarViewUtilities.getRangeBandRadiusTag(a1, u6, DateTimePickerRangeBandRole.End)
            end

            return fullCellBand()
        end

        if if not a3 or not a2[1] then
            false
        else
            if a2[2] then
                DateTimeUtilities.isDateWithinRange(
                    a1,
                    {startDate = a2[1], endDate = a2[2]}
                )
            else
                false then
            return fullCellBand()
        end

        return nil, nil, nil
    end

    return nil, nil, nil
end

return {
    getDayCellAppearance = function(a1, a2, a3, a4, a5)
        -- Line: 130
        -- upvalues: isDaySelected (val), getRangeBand (val), DateTimeUtilities (val)
        -- types: a1: userdata, a2: table, a3: table, a4: boolean
        local v1 = isDaySelected(a1, a2, a4)
        local v2, v3, v4 = getRangeBand(a1, a3, a4, v1)
        local v5 = {bandPosition = v2, bandRadiusTag = v4, bandSize = v3}
        v5.isHighlighted = if not a4 or not a3[1] then
            false
        else
            if a3[2] then
                DateTimeUtilities.isDateWithinRange(
                    a1,
                    {startDate = a3[1], endDate = a3[2]}
                )
            else
                false
        v5.isSelectable = if not a5 then
            true
        else
            if DateTimeUtilities.isDateWithinRange(a1, a5) then true else false
        v5.isSelected = v1

        return v5
    end,
    getRangeBand = getRangeBand,
    isDayHighlighted = function(a1, a2, a3) -- Line: 59; upvalues: DateTimeUtilities (val); types: a1: userdata, a2: table, a3: boolean
        if not a3 then
            return false
        end

        if a2[1] and a2[2] then
            return DateTimeUtilities.isDateWithinRange(
                a1,
                {startDate = a2[1], endDate = a2[2]}
            )
        end

        return false
    end,
    isDaySelectable = function(a1, a2) -- Line: 123; upvalues: DateTimeUtilities (val); types: a1: userdata
        if a2 and not DateTimeUtilities.isDateWithinRange(a1, a2) then
            return false
        end

        return true
    end,
    isDaySelected = isDaySelected,
    resolveHighlightDates = function(a1, a2) -- Line: 49; upvalues: DateTimeRangeSelectionUtilities (val); types: a1: table?, a2: userdata?
        if a1 and a1[1] then
            if not a1[2] and a2 then
                return DateTimeRangeSelectionUtilities.selectRangeEndpoint(a1, a2)
            end

            return a1
        end

        return a1 or {}
    end,
}