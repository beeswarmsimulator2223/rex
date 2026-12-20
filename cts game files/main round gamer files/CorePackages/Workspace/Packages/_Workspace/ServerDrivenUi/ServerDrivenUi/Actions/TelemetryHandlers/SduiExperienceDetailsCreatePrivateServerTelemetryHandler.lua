-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiExperienceDetailsCreatePrivateServerTelemetryHandler
-- Decompile time: 3.09 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local gameCreatePrivateGame = require(Parent.DiscoveryAnalytics).Events.gameCreatePrivateGame
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: getActionTelemetryFieldValue (val), SduiErrorType (val), Players (val), gameCreatePrivateGame (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "placeId")

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "ExperienceDetailsCreatePrivateServer telemetry missing placeId"},
            a3.appPage
        )
        return
    end

    local v2 = getActionTelemetryFieldValue(a1, a2, "ctx") or "ExperienceDetailsOverflow"
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return
    end

    gameCreatePrivateGame(
        {ctx = v2, uid = tostring(LocalPlayer.UserId), placeId = tostring(v1)},
        v2
    )
end