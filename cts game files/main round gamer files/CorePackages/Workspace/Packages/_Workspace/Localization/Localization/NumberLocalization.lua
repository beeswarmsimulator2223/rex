-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.NumberLocalization
-- Decompile time: 21.80 ms

local RoundingBehaviour = require(script.Parent.RoundingBehaviour)
local Logger = require(script.Parent.Logger)

game:DefineFastFlag("AllowNumberLocalizationSigFigParam", false)

local u16 = {
    ["en-us"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "K"},
        {1000000, "M"},
        {1000000000, "B"},
    },
    ["es-es"] = {
        decimalSeparator = ",",
        groupDelimiter = ".",
        {1, ""},
        {1000, " mil"},
        {1000000, " M"},
    },
    ["fr-fr"] = {
        decimalSeparator = ",",
        groupDelimiter = " ",
        {1, ""},
        {1000, " k"},
        {1000000, " M"},
        {1000000000, " Md"},
    },
    ["de-de"] = {
        decimalSeparator = ",",
        groupDelimiter = " ",
        {1, ""},
        {1000, " Tsd."},
        {1000000, " Mio."},
        {1000000000, " Mrd."},
    },
    ["pt-br"] = {
        decimalSeparator = ",",
        groupDelimiter = ".",
        {1, ""},
        {1000, " mil"},
        {1000000, " mi"},
        {1000000000, " bi"},
    },
    ["zh-cn"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "千"},
        {10000, "万"},
        {100000000, "亿"},
    },
    ["zh-cjv"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "千"},
        {10000, "万"},
        {100000000, "亿"},
    },
    ["zh-tw"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "千"},
        {10000, "萬"},
        {100000000, "億"},
    },
    ["ko-kr"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "천"},
        {10000, "만"},
        {100000000, "억"},
    },
    ["ja-jp"] = {
        decimalSeparator = ".",
        groupDelimiter = ",",
        {1, ""},
        {1000, "千"},
        {10000, "万"},
        {100000000, "億"},
    },
    ["it-it"] = {
        decimalSeparator = ",",
        groupDelimiter = " ",
        {1, ""},
        {1000, " mila"},
        {1000000, " Mln"},
        {1000000000, " Mld"},
    },
    ["ru-ru"] = {
        decimalSeparator = ",",
        groupDelimiter = ".",
        {1, ""},
        {1000, " тыс"},
        {1000000, " млн"},
        {1000000000, " млрд"},
    },
    ["id-id"] = {
        decimalSeparator = ",",
        groupDelimiter = ".",
        {1, ""},
        {1000, " rb"},
        {1000000, " jt"},
        {1000000000, " M"},
    },
    ["vi-vn"] = {
        decimalSeparator = ".",
        groupDelimiter = " ",
        {1, ""},
        {1000, " N"},
        {1000000, " Tr"},
        {1000000000, " T"},
    },
    ["tr-tr"] = {
        decimalSeparator = ",",
        groupDelimiter = ".",
        {1, ""},
        {1000, " B"},
        {1000000, " Mn"},
        {1000000000, " Mr"},
    },
}
u16["en-gb"] = u16["en-us"]
u16["es-mx"] = u16["es-es"]
u16["th-th"] = u16["en-us"]

local function findDecimalPointIndex(a1) -- Line: 172
    return string.find(a1, "%.") or #a1 + 1
end

local function findDecimalOffset(a1) -- Line: 177
    if a1 == 0 then
        return 0
    end

    return -(math.floor((math.log10((math.abs(a1))))) + 1)
end

local function roundToSignificantDigits(a1, a2, a3) -- Line: 186; upvalues: RoundingBehaviour (val)
    local v1 = 10
        ^ (a2
            + (if a1 ~= 0 then -(math.floor((math.log10((math.abs(a1))))) + 1) else 0))
    return (if a3 ~= RoundingBehaviour.Truncate then
        math.floor(a1 * v1 + 0.5)
    else
        math.modf(a1 * v1))
        / v1
end

local function addGroupDelimiters(a1, a2) -- Line: 198
    local v1, v2
    local v3 = a1
    local v4 = string.format("%%1%s%%2", a2)

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", v4)
        v3 = v1
    until v2 == 0

    return v3
end

local function findDenominationEntry(a1, a2, a3) -- Line: 211; upvalues: RoundingBehaviour (val)
    local v1, v2
    local v3 = a1[1]
    local v4 = math.abs(a2)
    local v5, v6 = a1, a3

    for i = #a1, 2, -1 do
        v1 = v5[i]
        v2 = if v6 ~= RoundingBehaviour.Truncate then
            v1[1] - v5[i - 1][1] / 2
        else
            v1[1]

        if v2 <= v4 then
            return v1
        end
    end

    return v3
end

local u247 = {}

function u247.localize(a1, a2) -- Line: 232; upvalues: u16 (val), Logger (val), addGroupDelimiters (val)
    if a1 == 0 then
        return "0"
    end

    local v1 = u16[a2]

    if not v1 then
        v1 = u16["en-us"]
        Logger:warning((string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(a2), "en-us")))
    end

    if v1.groupDelimiter then
        return (addGroupDelimiters(a1, v1.groupDelimiter))
    end

    return a1
end

function u247.abbreviate(a1, a2, a3, a4)
    -- Line: 257
    -- upvalues: RoundingBehaviour (val), u16 (val), Logger (val), findDenominationEntry (val), addGroupDelimiters (val)
    if a1 == 0 then
        return "0"
    end

    if a3 == nil then
        a3 = RoundingBehaviour.RoundToClosest
    end

    local v1 = if not game:GetFastFlag("AllowNumberLocalizationSigFigParam") then
        3
    else
        if a4 ~= nil then a4 else 3
    local v2 = u16[a2]

    if not v2 then
        v2 = u16["en-us"]
        Logger:warning((string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(a2), "en-us")))
    end

    local v3 = findDenominationEntry(v2, a1, a3)
    local v4 = v3[1]
    local v5 = v3[2]
    local v6 = a1 / v4
    local v7 = 10
        ^ (v1
            + (if v6 ~= 0 then -(math.floor((math.log10((math.abs(v6))))) + 1) else 0))
    local v8 = (if a3 ~= RoundingBehaviour.Truncate then
        math.floor(v6 * v7 + 0.5)
    else
        math.modf(v6 * v7))
        / v7
    local v9 = tostring(if a3 ~= RoundingBehaviour.Truncate then math.floor(v8 * 10 + 0.5) / 10 else math.modf(v8 * 10) / 10)
    local v10 = string.find(v9, "%.") or #v9 + 1
    local v11 = string.sub(v9, 1, v10 - 1)
    v7 = string.sub(v9, v10 + 1, #v9)

    if v2.groupDelimiter then
        v11 = addGroupDelimiters(v11, v2.groupDelimiter)
    end

    if #v7 > 0 then
        return v11 .. v2.decimalSeparator .. v7 .. v5
    end

    return v11 .. v5
end

function u247.localizeDecimal(a1, a2, a3) -- Line: 327; upvalues: u16 (val), Logger (val), addGroupDelimiters (val)
    if a1 == 0 then
        return "0"
    end

    if a3 == nil then
        a3 = 2
    end

    local v1 = u16[a2]

    if not v1 then
        v1 = u16["en-us"]
        Logger:warning((string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(a2), "en-us")))
    end

    local v2 = 10 ^ a3
    local v3 = math.floor((math.abs(a1)) * v2 + 0.5) / v2
    local v4 = if not (a1 < 0) then "" else if v3 == 0 then "" else "-"
    local v5 = string.format(string.format("%%.%df", a3), v3)
    local v6 = string.find(v5, "%.") or #v5 + 1
    local v7 = string.sub(v5, 1, v6 - 1)
    local v8 = string.sub(v5, v6 + 1, #v5)

    if v1.groupDelimiter then
        v7 = addGroupDelimiters(v7, v1.groupDelimiter)
    end

    v8 = string.gsub(v8, "0+$", "")

    if #v8 > 0 then
        return v4 .. v7 .. v1.decimalSeparator .. v8
    end

    return v4 .. v7
end

function u247.abbreviateDecimal(a1, a2, a3)
    -- Line: 375
    -- upvalues: u16 (val), findDenominationEntry (val), RoundingBehaviour (val), u247 (val)
    local v1 = findDenominationEntry(u16[a2] or u16["en-us"], a1, RoundingBehaviour.RoundToClosest)
    return (u247.localizeDecimal(a1 / v1[1], a2, a3)) .. v1[2]
end

u247.logger = Logger

return u247