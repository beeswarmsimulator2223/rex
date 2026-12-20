-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.SduiUsageAnalytics
-- Decompile time: 4.14 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    eventName = "sdui_type_usage",
    description = "Per-page-load delta of SDUI component types and action types observed for a given (page, version). `components` and `actions` are comma-joined strings convertible to `repeated string` server-side.",
    throttlingPercentage = 10000,
    lastUpdated = {26, 4, 24},
    backends = {"Points", "EventIngest"},
}
local u13 = {
    eventName = "sdui_param_usage",
    description = "Per-page-load delta of SDUI component-prop and action-param names observed for a given (page, version). `props` and `actionParams` are comma-joined strings convertible to `repeated string` server-side; each entry is shaped `componentType.propName` or `actionType.paramName`.",
    throttlingPercentage = 10000,
    lastUpdated = {26, 4, 24},
    backends = {"Points", "EventIngest"},
}

local function joinSet(a1) -- Line: 40; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, i)
    end

    table.sort(v1)

    return table.concat(v1, ",")
end

return {
    sendTypeUsageEvent = function(a1) -- Line: 63; upvalues: TelemetryService (val), u5 (val), joinSet (val); types: a1: table
        TelemetryService:LogEvent(
            u5,
            {
                customFields = {
                    page = a1.page,
                    version = a1.version,
                    components = joinSet(a1.componentTypes),
                    actions = joinSet(a1.actionTypes),
                },
                standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            }
        )
    end,
    sendParamUsageEvent = function(a1) -- Line: 75; upvalues: TelemetryService (val), u13 (val), joinSet (val); types: a1: table
        TelemetryService:LogEvent(
            u13,
            {
                customFields = {
                    page = a1.page,
                    version = a1.version,
                    props = joinSet(a1.props),
                    actionParams = joinSet(a1.actionParams),
                },
                standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            }
        )
    end,
}