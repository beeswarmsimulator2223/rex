-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.logActionTelemetry
-- Decompile time: 9.99 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local getSduiTelemetryHandlerNameRegistry = require(SduiCoreSystem.getSduiTelemetryHandlerNameRegistry)
local reportUnifiedLoggingAction = require(SduiCoreSystem.Analytics.reportUnifiedLoggingAction)

return function(a1, a2, a3, a4, a5)
    -- Line: 19
    -- upvalues: getSduiTelemetryHandlerNameRegistry (val), FFlagSduiErrorPaths (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), reportUnifiedLoggingAction (val)
    -- types: a1: string?
    if not a1 then
        if a2.telemetryHandler then
            a2.telemetryHandler(a3, a4, a5)
        end
    elseif a1 ~= "" then
        local v1 = getSduiTelemetryHandlerNameRegistry().getTelemetryHandler(a1)

        if not v1 then
            (FFlagSduiErrorPaths and a5.dependencies and a5.dependencies.logger or SduiLogger).reportError(
                SduiErrors.SduiErrorType.InvalidActionParams,
                {
                    message = ("Unknown telemetry handler name: %*"):format(a1),
                    name = a3.actionType,
                },
                a5.appPage
            )
        else
            v1(a3, a4, a5)
        end
    elseif a2.telemetryHandler then
        a2.telemetryHandler(a3, a4, a5)
    end

    local skipUnifiedLogging = a2.skipUnifiedLogging or a3.skipUnifiedLogging

    if not skipUnifiedLogging then
        if a4 == nil then
            (FFlagSduiErrorPaths and a5.dependencies and a5.dependencies.logger or SduiLogger).reportError(
                SduiErrors.SduiErrorType.NilAnalyticsContext,
                {
                    message = ("Could not reportUnifiedLoggingAction. Missing analyticsContext %*"):format(a3.actionType),
                    name = a3.actionType,
                },
                a5.appPage
            )
            return
        end

        reportUnifiedLoggingAction(a5, a3, a4)
    end
end