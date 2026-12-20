-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.RobloxTelemetry.CheckForAndFireValidCookieForNoCachedUserEvent
-- Decompile time: 2.82 ms

local AuthAnalytics = script:FindFirstAncestor("AuthAnalytics")
local Parent = AuthAnalytics.Parent
local TelemetryConfigs = require(AuthAnalytics.RobloxTelemetry.TelemetryConfigs)
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local FFlagUseSignalsForAuthenticationStatus = require(Parent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore
local u23 = {
    [LoginStatus.UNKNOWN] = true,
    [LoginStatus.LOGGED_OUT] = true,
    [LoginStatus.LOGGED_IN] = true,
}

local function normalizeAuthenticationStatusForTelemetry(a1) -- Line: 24; upvalues: u23 (val); types: a1: string?
    if a1 == nil then
        return "NIL"
    end

    if u23[a1] then
        return a1
    end

    return "UNRECOGNIZED"
end

return function(a1, a2, a3)
    -- Line: 34
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), GetAuthenticationStatusStore (val), LoginStatus (val)
    -- upvalues: TelemetryConfigs (val), u23 (val)
    return function(a1_2)
        -- Line: 37
        -- upvalues: FFlagUseSignalsForAuthenticationStatus (upval), GetAuthenticationStatusStore (upval)
        -- upvalues: LoginStatus (upval), a3 (val), a1 (val), a2 (val), TelemetryConfigs (upval), u23 (upval)
        local status = if not FFlagUseSignalsForAuthenticationStatus then
            a1_2:getState().AuthenticationStatus.status
        else
            GetAuthenticationStatusStore(false).getStatus(false)

        if status == LoginStatus.LOGGED_IN then
            return
        end

        ;((a3(a1)):andThen(function(a1)
            -- Line: 52
            -- upvalues: a2 (upval), TelemetryConfigs (upval), status (val), u23 (upval)
            a2:logRobloxTelemetryCounter(
                TelemetryConfigs.ValidCookieForNoCachedUserTelemetryConfig,
                1,
                {
                    authenticationStatus = if status ~= nil then if not u23[status] then "UNRECOGNIZED" else status else "NIL",
                }
            )
        end)):catch(function(a1) -- Line: 63
        end)
    end
end