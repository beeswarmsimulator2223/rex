-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.recordMilestone
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("PageLoadTracker")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local PageLoadConfig = require(script.Parent.PageLoadConfig)

require(script.Parent.PageLoadTypes)

local default = LoggingProtocol.default

function recordMilestone(a1) -- Line: 10; upvalues: default (val), PageLoadConfig (val)
    default:logRobloxTelemetryEvent(
        PageLoadConfig.PAGE_LOAD_SUMMARY_CONFIG,
        {Enum.TelemetryStandardizedField.AddOsInfo},
        a1
    )
end

return recordMilestone