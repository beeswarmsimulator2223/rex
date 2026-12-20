-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Time.Time.DateTime
-- Decompile time: 3.98 ms

local LocalizationService = game:GetService("LocalizationService")
local TimeZone = require(script.Parent.TimeZone)
local u10 = {}

function u10.new(a1, a2, a3, a4, a5, a6, a7) -- Line: 27; upvalues: u10 (val)
    local v1 = {
        dateTime = DateTime.fromUniversalTime(a1 or 1970, a2 or 1, a3 or 1, a4 or 0, a5 or 0, a6 or 0, a7 or 0),
    }
    setmetatable(v1, u10)

    return v1
end

function u10.now() -- Line: 45; upvalues: u10 (val)
    local v1 = {dateTime = DateTime.now()}
    setmetatable(v1, u10)

    return v1
end

function u10.fromUnixTimestamp(a1) -- Line: 58; upvalues: u10 (val)
    assert(type(a1) == "number", "Invalid argument #1 to fromUnixTimestamp, expected number.")

    local v1 = {dateTime = DateTime.fromUnixTimestampMillis(a1 * 1000)}
    setmetatable(v1, u10)

    return v1
end

function u10.fromUnixTimestampMillis(a1) -- Line: 73; upvalues: u10 (val)
    assert(type(a1) == "number", "Invalid argument #1 to fromUnixTimestampMillis, expected number.")

    local v1 = {dateTime = DateTime.fromUnixTimestampMillis(a1)}
    setmetatable(v1, u10)

    return v1
end

function u10.fromIsoDate(a1) -- Line: 89; upvalues: u10 (val)
    assert(type(a1) == "string", "Invalid argument #1 to DateTime.fromIsoDate, expected string.")

    local v1 = {dateTime = DateTime.fromIsoDate(a1)}
    setmetatable(v1, u10)

    return v1
end

function u10:Format(a2, a3, a4) -- Line: 106; upvalues: TimeZone (val), LocalizationService (val)
    assert(type(a2) == "string", "Invalid argument #1 to Format, expected string.")

    local v1 = a3 or TimeZone.Current
    local v2 = a4 or LocalizationService.RobloxLocaleId

    if v1 == TimeZone.UTC then
        return self.dateTime:FormatUniversalTime(a2, v2)
    end

    if v1 == TimeZone.Current then
        return self.dateTime:FormatLocalTime(a2, v2)
    end

    error(("Invalid TimeZone \"%s\""):format((tostring(v1))), 2)
end

function u10.GetValues(a1, a2) -- Line: 129; upvalues: TimeZone (val)
    local v1 = a2 or TimeZone.Current

    if v1 == TimeZone.UTC then
        return a1.dateTime:ToUniversalTime()
    end

    if v1 == TimeZone.Current then
        return a1.dateTime:ToLocalTime()
    end

    error(("Invalid TimeZone \"%s\""):format((tostring(v1))), 2)
end

function u10.GetUnixTimestamp(a1) -- Line: 144
    if 0 < a1.dateTime:ToUniversalTime().Millisecond then
        return a1.dateTime.UnixTimestamp + a1.dateTime.UnixTimestampMillis % 1000 / 1000
    end

    return a1.dateTime.UnixTimestamp
end

function u10.GetIsoDate(a1) -- Line: 158
    return a1.dateTime:ToIsoDate()
end

function u10.GetLongRelativeTime(a1, a2, a3, a4) -- Line: 166
    return a1:Format("lll", a3, a4)
end

function u10.GetShortRelativeTime(a1, a2, a3, a4) -- Line: 175; upvalues: TimeZone (val)
    return a1:Format("ll", a3 or TimeZone.Current, a4)
end

u10.__index = u10

return u10