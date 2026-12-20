-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiGameDetailsSubpageTelemetryHandler
-- Decompile time: 3.36 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local gameDetailsSubpage = DiscoveryAnalytics.Events.gameDetailsSubpage

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: getActionTelemetryFieldValue (val), SduiErrorType (val), gameDetailsSubpage (val), Players (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "subpage")
    local v2 = getActionTelemetryFieldValue(a1, a2, "universeId")
    local v3 = getActionTelemetryFieldValue(a1, a2, "placeId")
    local v4 = getActionTelemetryFieldValue(a1, a2, "eventContext") or "GameInfoRow"
    local v5 = getActionTelemetryFieldValue(a1, a2, "ctx") or v4
    local v6 = getActionTelemetryFieldValue(a1, a2, "action")

    if typeof(v1) == "string" and v1 ~= "" then
        local v7 = typeof(v3)

        if v7 ~= "string" and v7 ~= "number" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "SduiGameDetailsSubpageTelemetryHandler",
                    propName = "placeId",
                    message = ("Invalid placeId (expected string or number, got %*)"):format(v7),
                },
                a3.appPage
            )
            return
        end

        if v3 == "" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "SduiGameDetailsSubpageTelemetryHandler",
                    propName = "placeId",
                    message = ("Invalid placeId (expected string or number, got %*)"):format(v7),
                },
                a3.appPage
            )
            return
        end

        local v8 = typeof(v2)

        if v8 ~= "string" and v8 ~= "number" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "SduiGameDetailsSubpageTelemetryHandler",
                    propName = "universeId",
                    message = ("Invalid universeId (expected string or number, got %*)"):format(v8),
                },
                a3.appPage
            )
            return
        end

        if v2 == "" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "SduiGameDetailsSubpageTelemetryHandler",
                    propName = "universeId",
                    message = ("Invalid universeId (expected string or number, got %*)"):format(v8),
                },
                a3.appPage
            )
            return
        end

        gameDetailsSubpage(
            {
                uid = tostring(if not Players.LocalPlayer then "" else Players.LocalPlayer.UserId),
                placeId = tostring(v3),
                subpage = v1,
                universeId = tostring(v2),
                action = v6,
                ctx = v5,
            },
            v4
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = "SduiGameDetailsSubpageTelemetryHandler",
            message = "Missing or non-string `subpage` (server must set this on analyticsData or actionParams)",
            propName = "subpage",
        },
        a3.appPage
    )
end