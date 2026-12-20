-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeCalendarDayConfigUtilities
-- Decompile time: 3.95 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimeCalendarConstants = require(script.Parent.DateTimeCalendarConstants)

require(script.Parent.DateTimeCalendarViewUtilities)

local DateTimePickerCalendarDayKeyPrefix = require(Foundation.Enums.DateTimePickerCalendarDayKeyPrefix)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local DAYS_PER_WEEK = DateTimeCalendarConstants.DAYS_PER_WEEK
local NUM_ELEMENTS_IN_DATES_GRID = DateTimeCalendarConstants.NUM_ELEMENTS_IN_DATES_GRID
local NUM_NON_DAY_ELEMENTS = DateTimeCalendarConstants.NUM_NON_DAY_ELEMENTS
local NUM_WEEKDAY_HEADERS = DateTimeCalendarConstants.NUM_WEEKDAY_HEADERS

local function countLeadingPadDays(a1, a2)
    -- Line: 49
    -- upvalues: DateTimeUtilities (val), DAYS_PER_WEEK (val)
    -- types: a1: number, a2: number
    local v1 = DateTimeUtilities.getFirstDayOfWeek(a1, a2)

    if v1 == 0 then
        return DAYS_PER_WEEK
    end

    return v1
end

local function countTrailingEmptyDays(a1, a2)
    -- Line: 55
    -- upvalues: DAYS_PER_WEEK (val)
    -- types: a1: number, a2: number
    return (DAYS_PER_WEEK - (a1 + a2) % DAYS_PER_WEEK) % DAYS_PER_WEEK
end

return {
    buildCalendarDayConfigs = function(a1)
        -- Line: 59
        -- upvalues: NUM_WEEKDAY_HEADERS (val), DateTimeUtilities (val), DAYS_PER_WEEK (val)
        -- upvalues: DateTimePickerCalendarDayKeyPrefix (val), NUM_NON_DAY_ELEMENTS (val)
        -- upvalues: NUM_ELEMENTS_IN_DATES_GRID (val)
        local v1, v2
        local v3 = {}
        local v4 = NUM_WEEKDAY_HEADERS + 1
        local v5, v6 = DateTimeUtilities.getPrevMonthInfo(a1.month, a1.year)
        local v7 = DateTimeUtilities.getDaysInMonth(v5, v6)
        local v8 = DateTimeUtilities.getFirstDayOfWeek(a1.month, a1.year)

        for i = 1, if v8 ~= 0 then v8 else DAYS_PER_WEEK do
            table.insert(
                v3,
                {
                    day = v7 - v1 + i,
                    keyPrefix = DateTimePickerCalendarDayKeyPrefix.PrevMonth,
                    LayoutOrder = v4,
                    month = v5,
                    year = v6,
                }
            )

            v4 = v4 + 1
        end

        for j = 1, (DateTimeUtilities.getDaysInMonth(a1.month, a1.year)) do
            table.insert(
                v3,
                {
                    applyEmphasis = true,
                    day = j,
                    keyPrefix = DateTimePickerCalendarDayKeyPrefix.CurrentMonth,
                    LayoutOrder = v4,
                    month = a1.month,
                    year = a1.year,
                }
            )

            v4 = v4 + 1
        end

        local v9 = DateTimeUtilities.getLastDayOfWeek(a1.month, a1.year)
        v2, v8 = DateTimeUtilities.getNextMonthInfo(a1.month, a1.year)
        local v10 = DAYS_PER_WEEK - (v9 + 1)
        local v11 = NUM_NON_DAY_ELEMENTS + #v3

        if v10 + v11 < NUM_ELEMENTS_IN_DATES_GRID then
            v10 = v10 + (NUM_ELEMENTS_IN_DATES_GRID - v11 - v10)
        end

        for k = 1, v10 do
            table.insert(
                v3,
                {
                    day = k,
                    keyPrefix = DateTimePickerCalendarDayKeyPrefix.NextMonth,
                    LayoutOrder = v4,
                    month = v2,
                    year = v8,
                }
            )

            v4 = v4 + 1
        end

        return v3
    end,
    buildTwoMonthPaneCellConfigs = function(a1, a2)
        -- Line: 114
        -- upvalues: NUM_WEEKDAY_HEADERS (val), DateTimeUtilities (val), DAYS_PER_WEEK (val)
        -- types: a1: number, a2: number
        local v1 = {}
        local v2 = NUM_WEEKDAY_HEADERS + 1
        local v3 = DateTimeUtilities.getFirstDayOfWeek(a1, a2)

        for i = 1, v3 do
            table.insert(
                v1,
                {key = ("lead-%*"):format(i), LayoutOrder = v2}
            )

            v2 = v2 + 1
        end

        local v4 = DateTimeUtilities.getDaysInMonth(a1, a2)

        for j = 1, v4 do
            table.insert(
                v1,
                {
                    day = j,
                    key = ("day-%*"):format(j),
                    LayoutOrder = v2,
                    month = a1,
                    year = a2,
                }
            )

            v2 = v2 + 1
        end

        local v5 = (DAYS_PER_WEEK - (v3 + v4) % DAYS_PER_WEEK) % DAYS_PER_WEEK

        for k = 1, v5 do
            table.insert(
                v1,
                {key = ("trail-%*"):format(k), LayoutOrder = v2}
            )

            v2 = v2 + 1
        end

        return v1
    end,
}