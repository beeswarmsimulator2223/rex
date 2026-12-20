-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.RobloxTelemetry.CredentialSheetTelemetry
-- Decompile time: 2.16 ms

local Parent = (script:FindFirstAncestor("AuthAnalytics")).Parent
local default = (require(Parent.LoggingProtocol)).default
local TelemetryConfigs = require(script.Parent.TelemetryConfigs)
local u20 = game:DefineFastFlag("LuaAppCredentialSheetEventStream", false)
local u21 = {}
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetShownConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetShownEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetPasswordSelectedConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetPasswordSelectedEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetPasskeySelectedConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetPasskeySelectedEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetErrorConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetErrorEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetDismissedConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetDismissedEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetLoginSuccessConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetLoginSuccessEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetLoginFailureConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetLoginFailureEventConfig
u21[TelemetryConfigs.IosAuthServiceLoginCredentialSheetUnavailableConfig.eventName] = TelemetryConfigs.IosAuthServiceLoginCredentialSheetUnavailableEventConfig

return {
    report = function(a1, a2) -- Line: 27; upvalues: default (val), u20 (val), u21 (val); types: a2: table?
        default:logRobloxTelemetryCounter(a1, 1, a2)

        if not u20 then
            return
        end

        local v1 = u21[a1.eventName]

        if v1 == nil then
            return
        end

        default:logRobloxTelemetryEvent(v1, nil, a2)
    end,
}