-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TelemetryService.TelemetryService.EventStreamReporter
-- Decompile time: 1.56 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 9; upvalues: u0 (val)
    local v1 = {_isEnabled = true, _reporter = a1}
    setmetatable(v1, u0)

    return v1
end

function u0.setEnabled(a1, a2) -- Line: 19; types: a1: table, a2: boolean
    a1._isEnabled = a2
end

function u0.sendTelemetryEvent(a1, a2, a3, a4) -- Line: 26; types: a1: table, a2: string, a3: string, a4: table?
    local v1 = a4 or {}
    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected eventName to be a string")
    assert(type(v1) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")

    a1._reporter:logRobloxTelemetryEvent(
        {throttlingPercentage = 10000, eventName = a3, backends = {"EventIngest"}},
        {Enum.TelemetryStandardizedField.AddSessionInfo},
        v1,
        a2
    )
end

return u0