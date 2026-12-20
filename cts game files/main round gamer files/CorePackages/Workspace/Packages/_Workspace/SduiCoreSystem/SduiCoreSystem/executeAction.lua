-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.executeAction
-- Decompile time: 1.89 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local logActionTelemetry = require(SduiCoreSystem.Analytics.logActionTelemetry)

require(SduiCoreSystem.SduiActionType)
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local getSduiActionHandlerRegistry = require(SduiCoreSystem.getSduiActionHandlerRegistry)
local createSduiErrorLogger = require(SduiCoreSystem.createSduiErrorLogger)
local FFlagSduiErrorPaths = (require(SduiCoreSystem.Parent.SharedFlags)).FFlagSduiErrorPaths

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: getSduiActionHandlerRegistry (val), FFlagSduiErrorPaths (val), createSduiErrorLogger (val)
    -- upvalues: logActionTelemetry (val)
    -- types: a4: userdata?
    if not a1 then
        return
    end

    assert(a1, "actionConfig must exist")

    local v1 = getSduiActionHandlerRegistry().getActionHandlerConfig(a1.actionType)

    if not v1 then
        return
    end

    assert(v1, "actionHandlerConfig must exist")

    if FFlagSduiErrorPaths then
        a3 = table.clone(a3)
        a3.dependencies = table.clone(a3.dependencies)
        a3.dependencies.logger = createSduiErrorLogger(a3.dependencies.logger, nil, a1.actionType)
    end

    logActionTelemetry(a1.telemetryHandler, v1, a1, a2, a3)

    if v1.handler then
        return v1.handler(a1, a2, a3, a4)
    end
end