-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Time.Time.DateHelper
-- Decompile time: 11.62 ms

local Parent = script:FindFirstAncestor("Time").Parent
local ArgCheck = require(Parent.ArgCheck)
local TimeUnit = require(script.Parent.TimeUnit)
local DateTime = require(script.Parent.DateTime)
local GetFFlagSignUpBirthdayPickerRequireManualSelection = (require(Parent.SharedFlags)).GetFFlagSignUpBirthdayPickerRequireManualSelection
local v1 = {
    ReasonDateInvalid = {
        IsFutureDate = "IsFutureDate",
        IsInvalidDayOfMonth = "IsInvalidDayOfMonth",
        IsIncompleteDate = "IsIncompleteDate",
    },
    MonthsLocalizationKeys = {
        "CommonUI.Controls.Label.January",
        "CommonUI.Controls.Label.February",
        "CommonUI.Controls.Label.March",
        "CommonUI.Controls.Label.April",
        "CommonUI.Controls.Label.May",
        "CommonUI.Controls.Label.June",
        "CommonUI.Controls.Label.July",
        "CommonUI.Controls.Label.August",
        "CommonUI.Controls.Label.September",
        "CommonUI.Controls.Label.October",
        "CommonUI.Controls.Label.November",
        "CommonUI.Controls.Label.December",
    },
}
local v2 = {
    ["en-us"] = {[TimeUnit.Months] = 1, [TimeUnit.Days] = 2, [TimeUnit.Years] = 3},
    ["es-es"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["fr-fr"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["de-de"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["pt-br"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["zh-cn"] = {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3},
    ["zh-cjv"] = {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3},
    ["zh-tw"] = {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3},
    ["ko-kr"] = {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3},
    ["ja-jp"] = {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3},
    ["it-it"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["ru-ru"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["id-id"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["vi-vn"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["th-th"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
    ["tr-tr"] = {[TimeUnit.Days] = 1, [TimeUnit.Months] = 2, [TimeUnit.Years] = 3},
}
local v3 = {
    __index = function(a1, a2) -- Line: 118; upvalues: TimeUnit (val)
        return {[TimeUnit.Years] = 1, [TimeUnit.Months] = 2, [TimeUnit.Days] = 3}
    end,
}
v1.DateTypeOrder = setmetatable(v2, v3)
v1.DayAffixLocalizationKey = "CommonUI.Controls.Label.Day"
local v4 = {
    __index = function(a1, a2) -- Line: 140
        return "None"
    end,
}
v1.DayAffixType = setmetatable(
    {["zh-cn"] = "Suffix", ["zh-tw"] = "Suffix", ["ko-kr"] = "Suffix", ["ja-jp"] = "Suffix"},
    v4
)
v1.YearAffixLocalizationKey = "CommonUI.Controls.Label.Year"
v4 = {
    __index = function(a1, a2) -- Line: 152
        return "None"
    end,
}
v1.YearAffixType = setmetatable(
    {["zh-cn"] = "Suffix", ["zh-tw"] = "Suffix", ["ko-kr"] = "Suffix", ["ja-jp"] = "Suffix"},
    v4
)

function v1:GetFormattedDayString(a2, a3, a4)
    -- Line: 157
    -- upvalues: TimeUnit (val)
    -- types: self: table, a2: number, a3: string, a4: string
    return self:GetFormattedString(TimeUnit.Days, a2, a3, a4)
end

function v1:GetFormattedYearString(a2, a3, a4)
    -- Line: 161
    -- upvalues: TimeUnit (val)
    -- types: self: table, a2: number, a3: string, a4: string
    return self:GetFormattedString(TimeUnit.Years, a2, a3, a4)
end

function v1:GetFormattedString(a2, a3, a4, a5)
    -- Line: 165
    -- upvalues: ArgCheck (val), TimeUnit (val)
    -- types: self: table, a2: string
    ArgCheck.isNotNil(a2, "timeUnit passed into DateHelper:GetFormattedString")
    ArgCheck.isNotNil(a4, "affix passed into DateHelper:GetFormattedString")

    local v1 = ArgCheck.isType(tostring(a3), "string", "dateValue passed into DateHelper:GetFormattedString")
    local v2 = nil

    if a2 == TimeUnit.Days then
        v2 = self.DayAffixType[a5]
    elseif a2 == TimeUnit.Years then
        v2 = self.YearAffixType[a5]
    end

    if v2 == "Prefix" then
        return a4 .. v1
    end

    if v2 == "Suffix" then
        return v1 .. a4
    end

    return v1
end

function v1.GetFormattedFullString(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 186
    -- upvalues: ArgCheck (val), TimeUnit (val)
    local v1 = ArgCheck.isType(a2, "string", "localizedMonthString passed into DateHelper:GetFormattedFullString")
    local v2 = ArgCheck.isType(a7, "string", "divider passed into DateHelper:GetFormattedFullString")
    local v3 = ArgCheck.isType(a8, "string", "localeKey passed into DateHelper:GetFormattedFullString")
    local v4 = a1.DateTypeOrder[v3]
    local FormattedDayString = a1:GetFormattedDayString(a3, a4, v3)
    local FormattedYearString = a1:GetFormattedYearString(a5, a6, v3)
    local v5 = ""
    local v6 = {
        [v4[TimeUnit.Months]] = v1,
        [v4[TimeUnit.Days]] = FormattedDayString,
        [v4[TimeUnit.Years]] = FormattedYearString,
    }

    for i, v in ipairs(v6) do
        v5 = v5 .. v

        if i < #v6 then
            v5 = v5 .. v2
        end
    end

    return v5
end

local function getCurrentDate() -- Line: 217; upvalues: DateTime (val), TimeUnit (val), ArgCheck (val)
    local Values = DateTime.now():GetValues()
    local v1 = {}
    v1[TimeUnit.Months] = (ArgCheck.isNonNegativeNumber(Values.Month, "current month in BirthdayPicker"))
    v1[TimeUnit.Days] = (ArgCheck.isNonNegativeNumber(Values.Day, "current day in BirthdayPicker"))
    v1[TimeUnit.Years] = (ArgCheck.isNonNegativeNumber(Values.Year, "current year in BirthdayPicker"))

    return v1
end

function v1.getCurrentDate(a1) -- Line: 227; upvalues: getCurrentDate (val)
    return (getCurrentDate())
end

local function getCurrentDateWithOffset(a1)
    -- Line: 231
    -- upvalues: DateTime (val), TimeUnit (val), ArgCheck (val)
    -- types: a1: number
    local Values = DateTime.fromUnixTimestamp(DateTime.now():GetUnixTimestamp() + a1):GetValues()
    local v1 = {}
    v1[TimeUnit.Months] = (ArgCheck.isNonNegativeNumber(Values.Month, "current month in BirthdayPicker"))
    v1[TimeUnit.Days] = (ArgCheck.isNonNegativeNumber(Values.Day, "current day in BirthdayPicker"))
    v1[TimeUnit.Years] = (ArgCheck.isNonNegativeNumber(Values.Year, "current year in BirthdayPicker"))

    return v1
end

function v1.isLeapYear(a1, a2) -- Line: 242; types: a1: table, a2: number
    local v1 = false

    if a2 % 4 == 0 then
        v1 = true

        if a2 % 100 == 0 then
            v1 = a2 % 400 == 0
        end
    end

    return v1
end

local u184 = {}

function v1._isFutureDate(a1, a2, a3, a4, a5)
    -- Line: 248
    -- upvalues: TimeUnit (val)
    -- types: a1: table, a3: number, a4: number, a5: number
    if a2[TimeUnit.Years] < a5 then
        return true
    end

    if a5 == a2[TimeUnit.Years] and a2[TimeUnit.Months] < a3 then
        return true
    end

    if a5 == a2[TimeUnit.Years]
        and a3 == a2[TimeUnit.Months]
        and a2[TimeUnit.Days] < a4 then
        return true
    end

    return false
end

function v1.isFutureDate(a1, a2, a3, a4)
    -- Line: 264
    -- upvalues: getCurrentDate (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    return a1:_isFutureDate(getCurrentDate(), a2, a3, a4)
end

function v1:isRecentOrFutureDate(a2, a3, a4)
    -- Line: 270
    -- upvalues: getCurrentDateWithOffset (val)
    -- types: self: table, a2: number, a3: number, a4: number
    return self:_isFutureDate(getCurrentDateWithOffset(-172800), a2, a3, a4)
end

function v1:getLastDayOfTheMonthInYear(a2, a3)
    -- Line: 275
    -- upvalues: u184 (val)
    -- types: self: table, a2: number, a3: number
    if u184[a2] and u184[a2][a3] then
        return u184[a2][a3]
    end

    local v1 = if a2 ~= 2 then
        if a2 % 2 ~= 0 then
            if a2 % 2 ~= 1 then 31 else if not (a2 > 7) then 31 else 30
        else
            if a2 < 7 then 30 else if a2 % 2 ~= 1 then 31 else if not (a2 > 7) then 31 else 30
    else
        if not self:isLeapYear(a3) then 28 else 29

    if not u184[a2] then
        u184[a2] = {}
    end

    u184[a2][a3] = v1

    return v1
end

function v1:isInvalidDayOfTheMonth(a2, a3, a4) -- Line: 297; types: self: table, a2: number, a3: number, a4: number
    return self:getLastDayOfTheMonthInYear(a2, a4) < a3
end

function v1.isValidDate(a1, a2, a3, a4)
    -- Line: 309
    -- upvalues: GetFFlagSignUpBirthdayPickerRequireManualSelection (val)
    if not GetFFlagSignUpBirthdayPickerRequireManualSelection() then
        if a1:isRecentOrFutureDate(a2, a3, a4) then
            return false, a1.ReasonDateInvalid.IsFutureDate
        end

        if a1:isInvalidDayOfTheMonth(a2, a3, a4) then
            return false, a1.ReasonDateInvalid.IsInvalidDayOfMonth
        end

        return true, nil
    end

    if a2 ~= nil and a3 ~= nil and a4 ~= nil then
        if a1:isRecentOrFutureDate(a2, a3, a4) then
            return false, a1.ReasonDateInvalid.IsFutureDate
        end

        if a1:isInvalidDayOfTheMonth(a2, a3, a4) then
            return false, a1.ReasonDateInvalid.IsInvalidDayOfMonth
        end

        return true, nil
    end

    return false, a1.ReasonDateInvalid.IsIncompleteDate
end

local function generateCellDatas(a1, a2, a3) -- Line: 326; types: a1: number, a2: number, a3: number?
    local v1 = {}

    for i = a1, a2, a3 or 1 do
        table.insert(
            v1,
            {text = tostring(i), value = i}
        )
    end

    return v1
end

function v1.generateMonthCellDatas(a1) -- Line: 338; upvalues: generateCellDatas (val)
    return (generateCellDatas(1, 12))
end

function v1.generateDayCellDatas(a1) -- Line: 342; upvalues: generateCellDatas (val)
    return (generateCellDatas(1, 31))
end

function v1.generateYearCellDatas(a1, a2, a3)
    -- Line: 346
    -- upvalues: getCurrentDate (val), TimeUnit (val), generateCellDatas (val)
    -- types: a1: table, a2: number, a3: number
    return (generateCellDatas(a3 or (getCurrentDate())[TimeUnit.Years], a2 or a3 - 100, -1))
end

return v1