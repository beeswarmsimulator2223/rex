-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.reportMomentSkip
-- Decompile time: 1.91 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u9 = {
    eventName = "MomentsAnalyticsSkip",
    throttlingPercentage = 10000,
    description = "Counts schema-targeted moment-scoped analytics events skipped because the raw feedItemId was absent. Dimensioned by surface/reason/entry.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 9, 2},
}

local function defaultEmit(a1, a2, a3) -- Line: 62; upvalues: LoggingProtocol (val); types: a2: number, a3: table
    LoggingProtocol.default:logRobloxTelemetryCounter(a1, a2, a3)
end

return function(a1, a2, a3, a4)
    -- Line: 76
    -- upvalues: defaultEmit (val), u9 (val)
    -- types: a1: string, a2: string, a3: table?, a4: function?
    local v1 = {surface = a1, reason = a2}

    if a3 then
        if a3.entry ~= nil then
            v1.entry = a3.entry
        end

        if a3.action ~= nil then
            v1.action = a3.action
        end

        if a3.parentEntity ~= nil then
            v1.parentEntity = a3.parentEntity
        end
    end

    ;(a4 or defaultEmit)(u9, 1, v1)
end