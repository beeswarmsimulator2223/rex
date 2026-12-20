-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.DateTimeUtilities
-- Decompile time: 8.11 ms

local Foundation = script:FindFirstAncestor("Foundation")
local LocalizationService = require(Foundation.Utility.Wrappers).Services.LocalizationService
local Translator = require(Foundation.Utility.Localization.Translator)
local v1 = {
    Translator:FormatByKey("CommonUI.Controls.Label.January"),
    Translator:FormatByKey("CommonUI.Controls.Label.February"),
    Translator:FormatByKey("CommonUI.Controls.Label.March"),
    Translator:FormatByKey("CommonUI.Controls.Label.April"),
    Translator:FormatByKey("CommonUI.Controls.Label.May"),
    Translator:FormatByKey("CommonUI.Controls.Label.June"),
    Translator:FormatByKey("CommonUI.Controls.Label.July"),
    Translator:FormatByKey("CommonUI.Controls.Label.August"),
    Translator:FormatByKey("CommonUI.Controls.Label.September"),
    Translator:FormatByKey("CommonUI.Controls.Label.October"),
    Translator:FormatByKey("CommonUI.Controls.Label.November"),
    (Translator:FormatByKey("CommonUI.Controls.Label.December")),
}
local v2 = {
    Translator:FormatByKey("CommonUI.Controls.Label.SundayAbbreviated"),
    Translator:FormatByKey("CommonUI.Controls.Label.MondayAbbreviated"),
    Translator:FormatByKey("CommonUI.Controls.Label.TuesdayAbbreviated"),
    Translator:FormatByKey("CommonUI.Controls.Label.WednesdayAbbreviated"),
    Translator:FormatByKey("CommonUI.Controls.Label.ThursdayAbbreviated"),
    Translator:FormatByKey("CommonUI.Controls.Label.FridayAbbreviated"),
    (Translator:FormatByKey("CommonUI.Controls.Label.SaturdayAbbreviated")),
}

local function getDaysInMonth(a1, a2) -- Line: 49; types: a1: number, a2: number
    local v1 = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}

    if a1 == 2 then
        if a2 % 4 == 0 and a2 % 100 ~= 0 then
            return 29
        end

        if a2 % 400 == 0 then
            return 29
        end
    end

    return v1[a1]
end

local function getHoursAndMinutesFromString(a1) -- Line: 118; types: a1: string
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

return {
    formatLocalTime = function(a1, a2) -- Line: 243; upvalues: LocalizationService (val); types: a1: userdata, a2: boolean?
        local v1 = a1:FormatLocalTime("L", LocalizationService.RobloxLocaleId)

        if a2 then
            v1 = v1 .. ", " .. a1:FormatLocalTime("LT", LocalizationService.RobloxLocaleId)
        end

        return v1
    end,
    getDateTimeFromText = function(a1) -- Line: 173; upvalues: getHoursAndMinutesFromString (val); types: a1: string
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
            local u25, u26 = getHoursAndMinutesFromString(v2)

            if v1 then
                local u30 = u22:find("[/%.%-]")
                local success, err = pcall(function()
                    -- Line: 197
                    -- upvalues: u30 (val), u22 (val), u25 (val), u26 (val)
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
                    if os.date("*t", err.UnixTimestamp).isdst then
                        local UnixTimestamp = err.UnixTimestamp
                        err = DateTime.fromUnixTimestamp(UnixTimestamp - 3600)
                    end

                    return err
                end
            end

            return nil
        end

        return nil
    end,
    getDaysInMonth = getDaysInMonth,
    getFirstDayOfWeek = function(a1, a2) -- Line: 68; types: a1: number, a2: number
        local v1 = DateTime.fromLocalTime(a2, a1, 1)

        if v1 then
            return tonumber((v1:FormatLocalTime("d", "en-us"))) or 0
        end

        return 0
    end,
    getLastDayOfWeek = function(a1, a2) -- Line: 80; upvalues: getDaysInMonth (val); types: a1: number, a2: number
        local v1 = DateTime.fromLocalTime(a2, a1, (getDaysInMonth(a1, a2)))

        if v1 then
            return tonumber((v1:FormatLocalTime("d", "en-us"))) or 0
        end

        return 0
    end,
    getNextMonthInfo = function(a1, a2) -- Line: 236; types: a1: number, a2: number
        if a1 == 12 then
            return 1, a2 + 1
        end

        return a1 + 1, a2
    end,
    getPrevMonthInfo = function(a1, a2) -- Line: 229; types: a1: number, a2: number
        if a1 == 1 then
            return 12, a2 - 1
        end

        return a1 - 1, a2
    end,
    isDateWithinRange = function(a1, a2) -- Line: 104; types: a1: userdata, a2: table
        local v1 = a2.startDate:ToLocalTime()
        local UnixTimestamp = (DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day)).UnixTimestamp
        local v2 = a2.endDate:ToLocalTime()
        local UnixTimestamp_2 = (DateTime.fromLocalTime(v2.Year, v2.Month, v2.Day)).UnixTimestamp
        v2 = a1:ToLocalTime()
        local UnixTimestamp_3 = DateTime.fromLocalTime(v2.Year, v2.Month, v2.Day).UnixTimestamp
        v2 = false

        if UnixTimestamp <= UnixTimestamp_3 then
            v2 = UnixTimestamp_3 <= UnixTimestamp_2
        end

        return v2
    end,
    monthMap = v1,
    roundDownToNearestMinute = function(a1) -- Line: 98; types: a1: userdata
        local v1 = a1:ToLocalTime()
        return DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day, v1.Hour, v1.Minute, 0)
    end,
    roundToStartOfDay = function(a1) -- Line: 92; types: a1: userdata
        local v1 = a1:ToLocalTime()
        return DateTime.fromLocalTime(v1.Year, v1.Month, v1.Day).UnixTimestamp
    end,
    toLocalTime = function(a1) -- Line: 63; types: a1: userdata
        return (a1:ToLocalTime())
    end,
    weekdays = v2,
}