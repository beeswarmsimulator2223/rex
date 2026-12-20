-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiEnableEventNotificationsAction
-- Decompile time: 3.07 ms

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
            {name = "EnableEventNotifications", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local eventId = actionParams.eventId
    local universeId = actionParams.universeId
    local channel = actionParams.channel
    local networking = a3.dependencies.networking

    ;(VirtualEvents.enablePushNotifications(networking)):catch(function(a1)
        -- Line: 39
        -- upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {
                name = "EnableEventNotifications",
                message = "enablePushNotifications failed: " .. SduiParseHelpers.stringifyValue(a1),
            },
            a3.appPage
        )
    end)

    ;(VirtualEvents.neverShowNotificationsModalAgain(networking)):catch(function(a1)
        -- Line: 46
        -- upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {
                name = "EnableEventNotifications",
                message = "neverShowNotificationsModalAgain failed: " .. SduiParseHelpers.stringifyValue(a1),
            },
            a3.appPage
        )
    end)

    VirtualEvents.fireEventNotificationEnabled({
        virtualEventId = if not eventId then nil else tostring(eventId),
        universeId = if not universeId then nil else tostring(universeId),
        channel = if not channel then nil else tostring(channel),
    })

    a3.dependencies.dispatch(CloseCentralOverlay())
end