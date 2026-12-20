-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiDismissEventNotificationsModalAction
-- Decompile time: 2.32 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local VirtualEvents = require(Parent.VirtualEvents)
local CloseCentralOverlay = (require(Parent.CentralOverlay)).Thunks.CloseCentralOverlay
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: SduiErrorType (val), VirtualEvents (val), SduiParseHelpers (val), CloseCentralOverlay (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "DismissEventNotificationsModal", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    if actionParams.eventId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "DismissEventNotificationsModal", message = "Missing eventId", propName = "eventId"},
            a3.appPage
        )
    end

    ;(VirtualEvents.neverShowNotificationsModalAgain(a3.dependencies.networking)):catch(function(a1)
        -- Line: 44
        -- upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {
                name = "DismissEventNotificationsModal",
                message = "neverShowNotificationsModalAgain failed: " .. SduiParseHelpers.stringifyValue(a1),
            },
            a3.appPage
        )
    end)

    a3.dependencies.dispatch(CloseCentralOverlay())
end