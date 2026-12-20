-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Models.Birthday
-- Decompile time: 2.81 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ArgCheck = require(Parent.ArgCheck)
local DateTime = require(Parent.Time).DateTime
local u13 = {}
local u14 = {}
u13[u14] = true

function u13.new(a1) -- Line: 28; upvalues: ArgCheck (val), u13 (val); types: a1: table?
    local v1 = {Month = 1, Day = 1, Year = 1970}

    if a1 then
        local Month = a1.Month or v1.Month
        v1.Month = Month
        local Day = a1.Day or v1.Day
        v1.Day = Day
        local Year = a1.Year or v1.Year
        v1.Year = Year

        ArgCheck.isNonNegativeNumber(v1.Month, "month in Birthday constructor")
        ArgCheck.isNonNegativeNumber(v1.Day, "day in Birthday constructor")
        ArgCheck.isNonNegativeNumber(v1.Year, "year in Birthday constructor")
    end

    setmetatable(v1, u13)

    return v1
end

function u13.IsUnder13(a1) -- Line: 49; upvalues: u13 (val), DateTime (val)
    local v1 = u13.new(DateTime.now():GetValues())

    if v1.Year - 13 < a1.Year then
        return true
    end

    if a1.Year < v1.Year - 13 then
        return false
    end

    local v2 = true

    if not (v1.Month < a1.Month) then
        v2 = false

        if v1.Month == a1.Month then
            v2 = v1.Day < a1.Day
        end
    end

    return v2
end

function u13.GetAgeInYears(a1, a2) -- Line: 60; upvalues: DateTime (val), u13 (val)
    local v1 = u13.new(if not a2 then DateTime.now():GetValues() else a2)

    if v1.Month < a1.Month then
        return v1.Year - a1.Year - 1
    end

    if v1.Month == a1.Month and v1.Day < a1.Day then
        return v1.Year - a1.Year - 1
    end

    return v1.Year - a1.Year
end

function u13.FormatForEndpoint(a1) -- Line: 71
    return a1.Year .. "-" .. a1.Month .. "-" .. a1.Day .. "T12:00:00.000Z"
end

function u13.ToString(a1, a2) -- Line: 75; types: a2: string?
    local v1 = a2 or " "
    return a1.Month .. v1 .. a1.Day .. v1 .. a1.Year
end

function u13.is(a1) -- Line: 81; upvalues: u14 (val)
    if type(a1) ~= "table" then
        return false
    end

    return a1[u14] == true
end

u13.__index = u13

return u13