-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSduiOverlayAction
-- Decompile time: 6.79 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = (require(Parent.CentralOverlay)).Actions.SetCentralOverlay

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: SduiErrorType (val), SduiActionType (val), SetCentralOverlay (val), CentralOverlayType (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenSduiOverlay},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local configKey = actionParams.configKey
    local identifier = actionParams.identifier

    if not configKey then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing configKey in action params",
                name = SduiActionType.OpenSduiOverlay,
            },
            a3.appPage
        )
        return
    end

    if not identifier then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing identifier in action params",
                name = SduiActionType.OpenSduiOverlay,
            },
            a3.appPage
        )
        return
    end

    a3.dependencies.dispatch(
        SetCentralOverlay(
            CentralOverlayType.SduiOverlay,
            {configKey = configKey, identifier = identifier, appPage = a3.appPage}
        )
    )
end