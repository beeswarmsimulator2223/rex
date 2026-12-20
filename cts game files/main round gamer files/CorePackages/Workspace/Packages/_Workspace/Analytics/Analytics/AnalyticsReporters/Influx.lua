-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.AnalyticsReporters.Influx
-- Decompile time: 2.47 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 27; upvalues: u0 (val); types: a1: userdata
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "table" then
        v2 = v1 == "userdata"
    end

    assert(v2, "Unexpected value for reportingService")

    local v3 = {_isEnabled = true, _reporter = a1}
    setmetatable(v3, u0)

    return v3
end

function u0.setEnabled(a1, a2) -- Line: 40; types: a1: table, a2: boolean
    assert(type(a2) == "boolean", "Expected isEnabled to be a boolean")

    a1._isEnabled = a2
end

function u0.reportSeries(a1, a2, a3, a4) -- Line: 48; types: a1: table, a2: string, a3: table?, a4: number
    local v1 = a3 or {}
    assert(type(a2) == "string", "Expected seriesName to be a string")
    assert(type(v1) == "table", "Expected additionalArgs to be a table")
    assert(type(a4) == "number", "Expected throttlingPercent to be a number")

    local v2 = false

    if a4 >= 0 then
        v2 = a4 <= 10000
    end

    assert(v2, "throttlingPercent must be between 0 - 10,000")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:ReportInfluxSeries(a2, v1, a4)
end

return u0