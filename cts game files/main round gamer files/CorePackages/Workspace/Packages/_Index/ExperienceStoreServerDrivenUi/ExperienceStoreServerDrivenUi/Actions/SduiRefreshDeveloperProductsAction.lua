-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Actions.SduiRefreshDeveloperProductsAction
-- Decompile time: 1.91 ms

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local Players = game:GetService("Players")

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiErrorType (val), SduiActionType (val), Players (val), DataHydration (val)
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RefreshDeveloperProducts},
            a3.appPage
        )
        return
    end

    local placeId = actionParams.placeId

    if placeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing placeId", name = SduiActionType.RefreshDeveloperProducts},
            a3.appPage
        )
        return
    end

    local LocalPlayer = Players.LocalPlayer
    local UserId = LocalPlayer and LocalPlayer.UserId

    if UserId == nil then
        return
    end

    ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(UserId), (tostring(placeId)))
end