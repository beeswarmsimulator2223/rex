-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshGamePassesAction
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3) -- Line: 14; upvalues: SduiErrorType (val), SduiActionType (val), DataHydration (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RefreshGamePasses},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if universeId then
        DataHydration.Game.getGamePassStore(false).fetchPassesForUniverse(universeId)
    end
end