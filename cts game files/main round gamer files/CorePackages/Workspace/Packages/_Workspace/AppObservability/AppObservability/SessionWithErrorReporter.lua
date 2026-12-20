-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppObservability.AppObservability.SessionWithErrorReporter
-- Decompile time: 6.40 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {}
u5.__index = u5

function u5.new(a1, a2) -- Line: 43; upvalues: u5 (val); types: a2: number?
    local v1 = {
        _eventConfig = a1,
        _lastReportedTimestampBySeverity = {},
        _reportingInterval = a2 or 300,
        _lastReportedEventBySeverity = {},
    }
    local v2 = setmetatable(v1, u5)
    v2._lastReportedTimestampBySeverity.NO_SEVERITY = nil
    v2._lastReportedEventBySeverity.NO_SEVERITY = nil

    return v2
end

function u5.getCurrentTimeStamp(a1) -- Line: 67
    return os.time()
end

function u5.reportEvent(a1, a2, a3, a4)
    -- Line: 80
    -- upvalues: TelemetryService (val)
    -- types: a2: number, a4: string?
    local v1 = false
    local v2 = a1:getCurrentTimeStamp()
    local v3 = a4 or "NO_SEVERITY"
    local v4 = a1._lastReportedTimestampBySeverity[v3]

    if v4 == nil or a1._reportingInterval <= v2 - v4 then
        v1 = true
    end

    if v1 then
        if a4 ~= nil then
            if a3 == nil then
                a3 = {tag_severity = a4}
            elseif type(a3) == "table" then
                a3.tag_severity = a4
            end
        end

        TelemetryService:LogCounter(
            a1._eventConfig,
            {customFields = a3},
            a2 or 1
        )

        a1._lastReportedTimestampBySeverity[v3] = v2
        a1._lastReportedEventBySeverity[v3] = {count = a2, customFields = a3}
    end
end

return u5