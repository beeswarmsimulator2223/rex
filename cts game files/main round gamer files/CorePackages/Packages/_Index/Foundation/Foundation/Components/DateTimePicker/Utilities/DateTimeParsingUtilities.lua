-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Utilities.DateTimeParsingUtilities
-- Decompile time: 7.07 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DateTimeEqualityUtilities = require(script.Parent.DateTimeEqualityUtilities)
local DateTimePickerVariant = require(Foundation.Enums.DateTimePickerVariant)
local DateTimeUtilities = require(script.Parent.Parent.DateTimeUtilities)

local function parseTimeFromText(a1) -- Line: 18; types: a1: string
    local v1, v2, v3
    local v4 = a1:gsub("%s+", "")
    local v5 = string.match(v4, "^%d%d:%d%d$")
    local v6 = string.match(v4, "^%d%d?:%d%d[AP]M$")

    if not v5 and not v6 then
        return nil
    end

    if not v6 then
        v2, v3 = string.match(v4, "^(%d%d?):(%d%d)$")
        local v7 = tonumber(v2)
        v1 = tonumber(v3)

        if v7 and v1 and not (v7 < 0) and not (v7 > 23) and not (v1 < 0) and not (v1 > 59) then
            return v7, v1
        end

        return nil
    end

    v2, v3 = string.match(v4, "^(%d%d?):(%d%d)[AP]M$")
    local v8 = tonumber(v2)
    v1 = tonumber(v3)

    if v8 and v1 and not (v8 < 1) and not (v8 > 12) and not (v1 < 0) and not (v1 > 59) then
        if string.sub(v4, -2) == "PM" and v8 ~= 12 then
            return v8 + 12, v1
        end

        if string.sub(v4, -2) == "AM" and v8 == 12 then
            return 0, v1
        end

        return v8, v1
    end

    return nil
end

local function adjustForDaylightSaving(a1) -- Line: 68; types: a1: userdata
    local v1 = os.date("*t", a1.UnixTimestamp)

    if v1 and v1.isdst then
        return DateTime.fromUnixTimestamp(a1.UnixTimestamp - 3600)
    end

    return a1
end

local function parseDateTimeFromText(a1)
    -- Line: 83
    -- upvalues: parseTimeFromText (val), adjustForDaylightSaving (val)
    -- types: a1: string
    local v1, v2

    if not string.find(a1, ",") then
        v1 = a1
        v2 = "00:00"
    else
        local v3, v4 = a1:match("^([^,]+),%s*(.+)$")
        v1 = v3
        v2 = v4
    end

    if v1 and v2 then
        local u22 = v1:gsub("%s+", "")
        local u25, u26 = parseTimeFromText(v2)

        if u25 ~= nil and u26 ~= nil then
            local u30 = u22:find("[/%.%-]")
            local success, err = pcall(function() -- Line: 105; upvalues: u30 (val), u22 (val), u25 (val), u26 (val)
                local v1, v2, v3

                if u30 == 3 then
                    v1, v2, v3 = u22:match("^(%d%d)[/%.%-](%d%d)[/%.%-](%d%d%d%d)$")
                    return DateTime.fromLocalTime(tonumber(v3), tonumber(v1), tonumber(v2), u25, u26, 0)
                end

                if u30 == 5 then
                    v1, v2, v3 = u22:match("^(%d%d%d%d)[/%.%-](%d%d)[/%.%-](%d%d)$")
                    return DateTime.fromLocalTime(tonumber(v1), tonumber(v2), tonumber(v3), u25, u26, 0)
                end

                error("Invalid date format: " .. u22)
            end)

            if success and err then
                return adjustForDaylightSaving(err)
            end

            return nil
        end

        return nil
    end

    return nil
end

return {
    adjustForDaylightSaving = adjustForDaylightSaving,
    formatInputText = function(a1) -- Line: 176; upvalues: DateTimePickerVariant (val), DateTimeUtilities (val); types: a1: table
        local v1 = a1.dates[1]

        if not v1 then
            return ""
        end

        local v2 = true

        if a1.variant ~= DateTimePickerVariant.Dual then
            v2 = a1.variant == DateTimePickerVariant.DualWithPresets
        end

        if not v2 then
            return DateTimeUtilities.formatLocalTime(v1, a1.variant == DateTimePickerVariant.SingleWithTime)
        end

        local v3 = a1.dates[2]

        return (("%* - %*"):format(DateTimeUtilities.formatLocalTime(v1), if not v3 then "" else DateTimeUtilities.formatLocalTime(v3)))
    end,
    parseDateTimeFromText = parseDateTimeFromText,
    parseDualInputEndpoints = function(a1) -- Line: 132; upvalues: parseDateTimeFromText (val); types: a1: string
        local v1 = a1:split(" - ")
        local v2 = if not v1[1] then nil else parseDateTimeFromText((v1[1]:gsub("^%s*(.-)%s*$", "%1")))

        if v1[2] then
            return v2, (parseDateTimeFromText((v1[2]:gsub("^%s*(.-)%s*$", "%1"))))
        end

        return v2, nil
    end,
    parseInputToDraftDates = function(a1, a2)
        -- Line: 145
        -- upvalues: parseDateTimeFromText (val), DateTimeUtilities (val), DateTimeEqualityUtilities (val)
        -- types: a1: string
        if #a1:split(" - ") ~= 2 then
            return nil
        end

        local v1 = a1:split(" - ")
        local v2 = if not v1[1] then nil else parseDateTimeFromText((v1[1]:gsub("^%s*(.-)%s*$", "%1")))
        local v3 = if not v1[2] then nil else parseDateTimeFromText((v1[2]:gsub("^%s*(.-)%s*$", "%1")))
        local v4 = v2
        local v5 = v3

        if v4 and v5 then
            v1 = DateTimeUtilities.roundToStartOfDay(v4)

            if DateTimeUtilities.roundToStartOfDay(v5) < v1 then
                v1 = v5
                v5 = v4
                v4 = v1
            end

            if a2
                and not DateTimeEqualityUtilities.isRangeWithinSelectableRange(
                    {startDate = v4, endDate = v5},
                    a2
                ) then
                return nil
            end

            return {v4, v5}
        end

        return nil
    end,
    trimInputText = function(a1) -- Line: 124; types: a1: string
        return (a1:gsub("^%s*(.-)%s*$", "%1"))
    end,
}