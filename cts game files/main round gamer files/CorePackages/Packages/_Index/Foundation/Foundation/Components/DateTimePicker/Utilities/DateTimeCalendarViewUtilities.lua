-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeCalendarViewUtilities
-- Decompile time: 4.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimePickerRangeBandRole = require(Foundation.Enums.DateTimePickerRangeBandRole)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
local LocalizationService = (require(Foundation.Utility.Wrappers)).Services.LocalizationService

local function roundUpToNearestHalfHour(a1) -- Line: 35; upvalues: DateTimeUtilities (val); types: a1: userdata
    local v1
    local v2 = DateTimeUtilities.toLocalTime(a1)

    if v2.Second ~= 0 then
        v1 = DateTimeUtilities.roundToStartOfDay(a1)
        return DateTime.fromUnixTimestamp(v1 + (math.min((math.ceil((a1.UnixTimestamp - v1) / 1800)) * 1800, 84600)))
    end

    if v2.Minute ~= 0 and v2.Minute ~= 30 then
        v1 = DateTimeUtilities.roundToStartOfDay(a1)
        return DateTime.fromUnixTimestamp(v1 + (math.min((math.ceil((a1.UnixTimestamp - v1) / 1800)) * 1800, 84600)))
    end

    return DateTimeUtilities.roundDownToNearestMinute(a1)
end

return {
    getDayOfWeek = function(a1) -- Line: 117; types: a1: userdata
        return tonumber((a1:FormatLocalTime("d", "en-us"))) or 0
    end,
    getRangeBandRadiusTag = function(a1, a2, a3)
        -- Line: 130
        -- upvalues: DateTimeUtilities (val), DateTimePickerRangeBandRole (val)
        -- types: a1: userdata
        local v1, v2
        local v3 = DateTimeUtilities.roundToStartOfDay(a2.startDate)
        local v4 = DateTimeUtilities.roundToStartOfDay(a2.endDate)
        local v5 = math.min(v3, v4)
        local v6 = math.max(v3, v4)
        v3 = DateTimeUtilities.roundToStartOfDay(a1)
        v4 = v5 < v3
        v6 = v3 < v6
        local v7 = tonumber((a1:FormatLocalTime("d", "en-us"))) or 0

        if a3 ~= DateTimePickerRangeBandRole.Start then
            v2 = true

            if v7 ~= 0 then
                v2 = not v4
            end
        else
            v2 = false
        end

        if a3 ~= DateTimePickerRangeBandRole.End then
            v1 = true

            if v7 ~= 6 then
                v1 = not v6
            end
        else
            v1 = false
        end

        if v2 and v1 then
            return "radius-circle"
        end

        if v2 then
            return "radius-left-circle"
        end

        if v1 then
            return "radius-right-circle"
        end

        return ""
    end,
    getRangeDayBounds = function(a1) -- Line: 123; upvalues: DateTimeUtilities (val)
        local v1 = DateTimeUtilities.roundToStartOfDay(a1.startDate)
        local v2 = DateTimeUtilities.roundToStartOfDay(a1.endDate)

        return (math.min(v1, v2)), (math.max(v1, v2))
    end,
    getTimeSlotIndex = function(a1, a2) -- Line: 104; types: a1: table, a2: number?
        if a2 == nil then
            return nil
        end

        for i, j in a1 do
            if j.id == a2 then
                return i
            end
        end

        return nil
    end,
    getTimeSlotsForDay = function(a1)
        -- Line: 73
        -- upvalues: roundUpToNearestHalfHour (val), DateTimeUtilities (val), LocalizationService (val)
        -- types: a1: userdata
        local v1, v2, v3
        local v4 = DateTimeUtilities.toLocalTime((roundUpToNearestHalfHour(a1)))
        local UnixTimestamp = DateTime.fromLocalTime(v4.Year, v4.Month, v4.Day, v4.Hour, v4.Minute, 0).UnixTimestamp
        local v5 = {}

        for i = 0, 47 do
            v2 = math.floor(i / 2)
            v3 = i % 2 * 30
            v1 = DateTime.fromLocalTime(v4.Year, v4.Month, v4.Day, v2, v3, 0)

            table.insert(
                v5,
                {
                    id = v1.UnixTimestamp,
                    text = v1:FormatLocalTime("LT", LocalizationService.RobloxLocaleId),
                }
            )
        end

        return v5, UnixTimestamp
    end,
    resolveAnchorDate = function(a1, a2) -- Line: 53; types: a1: table?, a2: userdata?
        if a1 and a1[1] then
            return a1[1]
        end

        if a2 then
            return a2
        end

        return DateTime.now()
    end,
    roundUpToNearestHalfHour = roundUpToNearestHalfHour,
    toViewDate = function(a1) -- Line: 29; upvalues: DateTimeUtilities (val); types: a1: userdata
        local v1 = DateTimeUtilities.toLocalTime(a1)
        return {month = v1.Month, year = v1.Year}
    end,
}