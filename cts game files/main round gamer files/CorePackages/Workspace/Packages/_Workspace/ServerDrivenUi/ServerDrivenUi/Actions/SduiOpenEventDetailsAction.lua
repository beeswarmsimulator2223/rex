-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenEventDetailsAction
-- Decompile time: 5.32 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local navigateToEventDetails = require(Parent.VirtualEvents).navigateToEventDetails
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local FFlagLuaAppSduiEventDetailsEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsEnabled
local FFlagSduiActionsInheritPageSource = (require(Parent.SharedFlags)).FFlagSduiActionsInheritPageSource
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

return function(a1, a2, a3, a4)
    -- Line: 18
    -- upvalues: SduiErrorType (val), FFlagSduiActionsInheritPageSource (val), getActionTelemetryFieldValue (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsEnabled (val), navigateToEventDetails (val), AppPage (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "OpenEventDetails", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local eventId = actionParams.eventId

    if eventId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "OpenEventDetails", message = "Missing eventId", propName = "eventId"},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId
        or a2 and a2.analyticsData and a2.analyticsData.universeId
    local v1 = if not FFlagSduiActionsInheritPageSource then
        nil
    else
        getActionTelemetryFieldValue(a1, a2, "channel")
    local v2 = a3.dependencies.getNavigation()

    if not FFlagLuaAppSduiEventDetailsEnabled then
        v2.navigate(
            AppPage.EventDetails,
            {
                extraProps = {currentTime = DateTime.now(), virtualEventId = tostring(eventId)},
            }
        )
        return
    end

    local v3 = tostring(eventId)
    local v4 = if v1 == nil then nil else if v1 == "" then nil else tostring(v1)

    navigateToEventDetails(v2, v3, if not universeId then nil else tostring(universeId), v4)
end