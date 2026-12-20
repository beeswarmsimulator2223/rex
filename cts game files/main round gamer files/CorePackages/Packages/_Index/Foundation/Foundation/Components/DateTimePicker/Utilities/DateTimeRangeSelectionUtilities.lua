-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeRangeSelectionUtilities
-- Decompile time: 1.21 ms

local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)
return {
    normalizeDates = function(a1) -- Line: 9; types: a1: table
        local dates_2 = if typeof(a1.dates) ~= "table" then {a1.dates} else a1.dates
        local v1 = dates_2[2]

        if not a1.acceptsDateRange and v1 ~= nil then
            return {dates_2[1]}
        end

        return dates_2
    end,
    selectRangeEndpoint = function(a1, a2) -- Line: 25; upvalues: DateTimeUtilities (val); types: a1: table?, a2: userdata
        if a1 and a1[1] and not a1[2] then
            local v1 = a1[1]

            if (DateTimeUtilities.roundToStartOfDay(a2)) < DateTimeUtilities.roundToStartOfDay(v1) then
                return {a2, v1}
            end

            return {v1, a2}
        end

        return {a2}
    end,
}