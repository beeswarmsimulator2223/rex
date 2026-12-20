-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiDismissDialogAction
-- Decompile time: 1.28 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: SduiErrorType (val), SduiActionType (val), CloseCentralOverlay (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.DismissDialog},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    if actionParams.dialogType == "centralOverlay" then
        a3.dependencies.dispatch(CloseCentralOverlay())
    end
end