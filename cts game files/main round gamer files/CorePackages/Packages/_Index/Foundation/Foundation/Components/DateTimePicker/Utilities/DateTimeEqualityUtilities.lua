-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeEqualityUtilities
-- Decompile time: 2.56 ms

local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
return {
    areDatesEqual = function(a1, a2) -- Line: 27; types: a1: table?, a2: table?
        if a1 == nil and a2 == nil then
            return true
        end

        if a1 ~= nil and a2 ~= nil then
            local v1 = a1[1]
            local v2 = a2[1]

            if v1 == nil ~= (v2 == nil) then
                return false
            end

            if v1 and v2 and v1.UnixTimestamp ~= v2.UnixTimestamp then
                return false
            end

            local v3 = a1[2]
            local v4 = a2[2]

            if v3 == nil ~= (v4 == nil) then
                return false
            end

            if v3 and v4 and v3.UnixTimestamp ~= v4.UnixTimestamp then
                return false
            end

            return true
        end

        return false
    end,
    areDatesSameDayAsRange = function(a1, a2) -- Line: 20; upvalues: DateTimeUtilities (val); types: a1: table?
        if a1 and a1[1] and a1[2] then
            local v1 = a1[1]
            local startDate = a2.startDate
            local v2 = (DateTimeUtilities.roundToStartOfDay(v1))
                == DateTimeUtilities.roundToStartOfDay(startDate)

            if v2 then
                v1 = a1[2]
                local endDate = a2.endDate
                v2 = (DateTimeUtilities.roundToStartOfDay(v1))
                    == DateTimeUtilities.roundToStartOfDay(endDate)
            end

            return v2
        end

        return false
    end,
    isRangeWithinSelectableRange = function(a1, a2) -- Line: 10; upvalues: DateTimeUtilities (val)
        return DateTimeUtilities.isDateWithinRange(a1.startDate, a2)
            and DateTimeUtilities.isDateWithinRange(a1.endDate, a2)
    end,
    isSameDay = function(a1, a2) -- Line: 15; upvalues: DateTimeUtilities (val); types: a1: userdata, a2: userdata
        return (DateTimeUtilities.roundToStartOfDay(a1))
            == DateTimeUtilities.roundToStartOfDay(a2)
    end,
}