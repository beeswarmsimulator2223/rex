-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.AnalyticsReporters.GoogleAnalytics
-- Decompile time: 1.99 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 24; upvalues: u0 (val); types: a1: userdata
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

function u0.setEnabled(a1, a2) -- Line: 37; types: a1: table, a2: boolean
    assert(type(a2) == "boolean", "Expected isEnabled to be a boolean")

    a1._isEnabled = a2
end

function u0.trackEvent(a1, a2, a3, a4, a5)
    -- Line: 46
    -- types: a1: table, a2: string, a3: string, a4: string?, a5: number?
    assert(type(a2) == "string", "Expected category to be a string")
    assert(type(a3) == "string", "Expected action to be a string")

    if a4 then
        assert(type(a4) == "string", "Expected label to be a string")
    end

    if a5 then
        assert(type(a5) == "number", "Expected value to be a number")
        assert(a5 >= 0, "Expected value must not be a negative value")
    end

    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:TrackEvent(a2, a3, a4, a5)
end

return u0