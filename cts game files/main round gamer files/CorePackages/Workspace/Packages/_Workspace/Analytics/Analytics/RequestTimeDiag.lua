-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.RequestTimeDiag
-- Decompile time: 0.99 ms

local ReportToDiagByCountryCode = require(script.Parent.ReportToDiagByCountryCode)
local v1 = {}
v1.__index = v1

function v1.new(a1, a2) -- Line: 6
    assert(a2, "metricName is required")
    return (setmetatable(
        {metricName = a2, startTime = tick()},
        a1
    ))
end

function v1.report(a1) -- Line: 14; upvalues: ReportToDiagByCountryCode (val)
    ReportToDiagByCountryCode(a1.metricName, "RoundTripTime", tick() - a1.startTime, 100)
end

return v1