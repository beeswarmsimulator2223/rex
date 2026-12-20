-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimePresetRangesUtilities
-- Decompile time: 5.32 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimeCalendarViewUtilities = require(script.Parent.DateTimeCalendarViewUtilities)
local DateTimePickerDateRangePreset = require(Foundation.Enums.DateTimePickerDateRangePreset)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)

local function toStartOfDay(a1) -- Line: 16; upvalues: DateTimeUtilities (val); types: a1: userdata
    local v1 = DateTimeUtilities.toLocalTime(a1)
    return DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day)
end

local function shiftDays(a1, a2)
    -- Line: 25
    -- upvalues: DateTimeUtilities (val), toStartOfDay (val)
    -- types: a1: userdata, a2: number
    local v1 = DateTimeUtilities.toLocalTime(a1)
    return toStartOfDay(DateTime.fromUnixTimestamp((DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day, 12, 0, 0)).UnixTimestamp + a2 * 86400))
end

return {
    resolvePresetRange = function(a1, a2)
        -- Line: 35
        -- upvalues: DateTimeUtilities (val), DateTimePickerDateRangePreset (val), DateTimeCalendarViewUtilities (val)
        -- types: a2: userdata?
        local v1, v2, v3, v4, v5, v6
        local v7 = a2 or DateTime.now()
        local v8 = DateTimeUtilities.toLocalTime(v7)
        local v9 = DateTimeUtilities.toLocalTime(v7)
        local v10 = DateTime.fromLocalTime(v9.Year, v9.Month, v9.Day)

        if a1 == DateTimePickerDateRangePreset.Today then
            return {startDate = v10, endDate = v10}
        end

        if a1 == DateTimePickerDateRangePreset.ThisWeek then
            v3 = -DateTimeCalendarViewUtilities.getDayOfWeek(v7)
            v4 = DateTimeUtilities.toLocalTime(v10)
            v5 = DateTime.fromLocalTime(v4.Year, v4.Month, v4.Day, 12, 0, 0)
            v1 = DateTimeUtilities.toLocalTime((DateTime.fromUnixTimestamp(v5.UnixTimestamp + v3 * 86400)))
            v9 = DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day)
            v3 = {startDate = v9}
            v5 = DateTimeUtilities.toLocalTime(v9)
            v6 = DateTime.fromLocalTime(v5.Year, v5.Month, v5.Day, 12, 0, 0)
            v2 = DateTimeUtilities.toLocalTime((DateTime.fromUnixTimestamp(v6.UnixTimestamp + 518400)))
            v3.endDate = DateTime.fromLocalTime(v2.Year, v2.Month, v2.Day)

            return v3
        end

        if a1 ~= DateTimePickerDateRangePreset.LastWeek then
            if a1 == DateTimePickerDateRangePreset.ThisMonth then
                return {
                    startDate = DateTime.fromLocalTime(v8.Year, v8.Month, 1),
                    endDate = DateTime.fromLocalTime(v8.Year, v8.Month, DateTimeUtilities.getDaysInMonth(v8.Month, v8.Year)),
                }
            end

            if a1 == DateTimePickerDateRangePreset.ThisYear then
                return {
                    startDate = DateTime.fromLocalTime(v8.Year, 1, 1),
                    endDate = DateTime.fromLocalTime(v8.Year, 12, 31),
                }
            end

            return {
                startDate = DateTime.fromLocalTime(v8.Year - 1, 1, 1),
                endDate = DateTime.fromLocalTime(v8.Year - 1, 12, 31),
            }
        end

        v3 = -DateTimeCalendarViewUtilities.getDayOfWeek(v7) - 7
        v4 = DateTimeUtilities.toLocalTime(v10)
        v5 = DateTime.fromLocalTime(v4.Year, v4.Month, v4.Day, 12, 0, 0)
        v1 = DateTimeUtilities.toLocalTime((DateTime.fromUnixTimestamp(v5.UnixTimestamp + v3 * 86400)))
        v9 = DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day)
        v3 = {startDate = v9}
        v5 = DateTimeUtilities.toLocalTime(v9)
        v6 = DateTime.fromLocalTime(v5.Year, v5.Month, v5.Day, 12, 0, 0)
        v2 = DateTimeUtilities.toLocalTime((DateTime.fromUnixTimestamp(v6.UnixTimestamp + 518400)))
        v3.endDate = DateTime.fromLocalTime(v2.Year, v2.Month, v2.Day)

        return v3
    end,
}