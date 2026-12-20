-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRsvpToEventAction
-- Decompile time: 18.02 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local VirtualEvents = require(Parent.VirtualEvents)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local executeAction = SduiCoreSystem.executeAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local getExperienceEventInfoStore = DataHydration.ExperienceEvents.getExperienceEventInfoStore
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local FFlagEventRsvpPushUpsellEnabled = require(Parent.SharedFlags).FFlagEventRsvpPushUpsellEnabled
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local u56 = game:DefineFastInt("EventRsvpPushUpsellDelayMs", 1500)
local u57 = {
    [AppPage.ExperienceDetail] = true,
    [AppPage.GameDetail] = true,
    [AppPage.EventDetails] = true,
}

local function showRsvpSuccessToast(a1, a2, a3, a4)
    -- Line: 46
    -- upvalues: getSduiPageEntrySnackbarStore (val), Foundation (val)
    -- types: a2: string, a3: string, a4: string
    local v1 = (a1.dependencies.localization:Format("Feature.VirtualEvents.Label.ReminderSetForEventTime")):gsub(
        "{(.-)}",
        {eventName = a3, eventTime = a4}
    )
    ;(getSduiPageEntrySnackbarStore()).show(
        a2,
        {title = v1, icon = Foundation.Enums.IconName.CircleCheck}
    )
end

local function requestPushUpsell(a1, a2, a3, a4, a5)
    -- Line: 67
    -- upvalues: getSduiActionHandlerRegistry (val), SduiActionType (val), executeAction (val)
    -- types: a3: string, a4: string, a5: function
    if getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.FetchPrompts) == nil then
        a5(false)
        return
    end

    local v1 = {eventId = a3}

    if a4 ~= "" then
        v1.universeId = a4
    end

    executeAction(
        {
            actionType = SduiActionType.FetchPrompts,
            actionParams = {
                entryPoint = "AppEventRsvpGoing",
                includePushPermissionClientAttributes = true,
                clientAttributes = v1,
                onSettled = a5,
            },
        },
        a1,
        a2
    )
end

local function ignoreSettled(a1) -- Line: 93; types: a1: boolean
end

local function getCurrentPage(a1) -- Line: 95; upvalues: Parent (val), FFlagSignalsNavP3Dispatch (val)
    local NavigationRodux = require(Parent.NavigationRodux)
    local u5 = nil

    a1.dependencies.dispatch(function(a1)
        -- Line: 98
        -- upvalues: u5 (ref), FFlagSignalsNavP3Dispatch (upval), NavigationRodux (val)
        u5 = if not FFlagSignalsNavP3Dispatch then
            NavigationRodux.Selectors.selectCurrentLegacyPage(a1:getState())
        else
            NavigationRodux.GetLegacyNavigationStore(false).getCurrentPage(false)
    end)

    return u5
end

local function isStillOnRsvpPage(a1, a2, a3)
    -- Line: 109
    -- upvalues: Parent (val), FFlagSignalsNavP3Dispatch (val), AppPage (val)
    -- types: a2: table?, a3: string
    local NavigationRodux = require(Parent.NavigationRodux)
    local u7 = nil

    a1.dependencies.dispatch(function(a1)
        -- Line: 98
        -- upvalues: u7 (ref), FFlagSignalsNavP3Dispatch (upval), NavigationRodux (val)
        u7 = if not FFlagSignalsNavP3Dispatch then
            NavigationRodux.Selectors.selectCurrentLegacyPage(a1:getState())
        else
            NavigationRodux.GetLegacyNavigationStore(false).getCurrentPage(false)
    end)

    local v1 = u7

    if v1 == nil then
        return false
    end

    if a2 ~= nil and a2.rnKey ~= nil and v1.rnKey == a2.rnKey then
        return true
    end

    local extraProps = v1.extraProps
    local v2 = false

    if v1.name == AppPage.EventDetails then
        v2 = false

        if extraProps ~= nil then
            local eventId = extraProps.eventId or extraProps.virtualEventId
            v2 = tostring(eventId) == a3
        end
    end

    return v2
end

local function handleGoingWithPushUpsell(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 125
    -- upvalues: getActionTelemetryFieldValue (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: requestPushUpsell (val), showRsvpSuccessToast (val), u56 (val), isStillOnRsvpPage (val)
    -- upvalues: ignoreSettled (val)
    -- types: a2: string, a3: string, a4: boolean, a5: table?
    local notificationsModalIdentifier = (a6 and a6.actionParams or {}).notificationsModalIdentifier
    local u23 = tostring((getActionTelemetryFieldValue(a6, a7, "universeId", "")))

    local function openEventNotificationsModal()
        -- Line: 139
        -- upvalues: a8 (val), SetCentralOverlay (upval), CentralOverlayType (upval), notificationsModalIdentifier (val)
        a8.dependencies.dispatch(
            SetCentralOverlay(
                CentralOverlayType.SduiOverlay,
                {
                    configKey = a8.configKey,
                    identifier = notificationsModalIdentifier,
                    appPage = a8.appPage,
                }
            )
        )
    end

    local function getEventInfo() -- Line: 147; upvalues: a1 (val), a2 (val)
        local v1 = a1.getExperienceEventInfo(a2)
        return v1 and v1.data and v1.data(false)
    end

    if a4 and notificationsModalIdentifier then
        if not pcall(
            requestPushUpsell,
            a7,
            a8,
            tostring(a2),
            u23,
            function(a1)
                -- Line: 159
                -- upvalues: a8 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
                -- upvalues: notificationsModalIdentifier (val)
                -- types: a1: boolean
                if not a1 then
                    a8.dependencies.dispatch(
                        SetCentralOverlay(
                            CentralOverlayType.SduiOverlay,
                            {
                                configKey = a8.configKey,
                                identifier = notificationsModalIdentifier,
                                appPage = a8.appPage,
                            }
                        )
                    )
                end
            end
        ) then
            a8.dependencies.dispatch(
                SetCentralOverlay(
                    CentralOverlayType.SduiOverlay,
                    {
                        configKey = a8.configKey,
                        identifier = notificationsModalIdentifier,
                        appPage = a8.appPage,
                    }
                )
            )
        end

        return
    end

    local v1 = a1.getExperienceEventInfo(a2)
    local data = v1 and v1.data and v1.data(false)

    if not data then
        return
    end

    local title = data.title
    local v2 = a1.calculateDerivedField("formattedStartDate", data, false, a8.dependencies.localization)

    if title and v2 and data.userRsvp then
        showRsvpSuccessToast(a8, a3, title, v2)

        task.delay(
            u56 / 1000,
            function()
                -- Line: 183
                -- upvalues: a1 (val), a2 (val), isStillOnRsvpPage (upval), a8 (val), a5 (val)
                -- upvalues: requestPushUpsell (upval), a7 (val), u23 (val), ignoreSettled (upval)
                local v1 = a1.getExperienceEventInfo(a2)
                local data = v1 and v1.data and v1.data(false)

                if data and data.userRsvp then
                    if not isStillOnRsvpPage(a8, a5, (tostring(a2))) then
                        return
                    end

                    requestPushUpsell(a7, a8, tostring(a2), u23, ignoreSettled)
                end
            end
        )
    end
end

return function(a1, a2, a3, a4)
    -- Line: 195
    -- upvalues: SduiErrorType (val), VirtualEvents (val), getActionTelemetryFieldValue (val)
    -- upvalues: FFlagEventRsvpPushUpsellEnabled (val), u57 (val), Parent (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: getExperienceEventInfoStore (val), handleGoingWithPushUpsell (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), showRsvpSuccessToast (val)
    -- types: a4: userdata?
    local actionParams, u79

    if not a1 then
        actionParams = nil
    else
        actionParams = a1.actionParams

        if not actionParams then
            actionParams = nil
        end
    end

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "RsvpToEvent", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local eventId = actionParams.eventId

    if eventId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "RsvpToEvent", message = "Missing eventId", propName = "eventId"},
            a3.appPage
        )
        return
    end

    local userRsvp = actionParams.userRsvp
    VirtualEvents.fireVirtualEventRSVP({
        virtualEventId = tostring(eventId),
        universeId = tostring((getActionTelemetryFieldValue(a1, a2, "universeId", ""))),
        channel = tostring((getActionTelemetryFieldValue(a1, a2, "channel", ""))),
        status = if not userRsvp then "notGoing" else "going",
    })

    if not FFlagEventRsvpPushUpsellEnabled or userRsvp ~= true or not u57[a3.appPage] then
        u79 = nil
    else
        local NavigationRodux = require(Parent.NavigationRodux)
        local u73 = nil

        a3.dependencies.dispatch(function(a1)
            -- Line: 98
            -- upvalues: u73 (ref), FFlagSignalsNavP3Dispatch (upval), NavigationRodux (val)
            u73 = if not FFlagSignalsNavP3Dispatch then
                NavigationRodux.Selectors.selectCurrentLegacyPage(a1:getState())
            else
                NavigationRodux.GetLegacyNavigationStore(false).getCurrentPage(false)
        end)

        u79 = u73
    end

    local u82 = getExperienceEventInfoStore(false)
    local v1 = u82.patchRsvpStatus(eventId, userRsvp)

    if v1 then
        local entryPointKey = actionParams.entryPointKey

        if not entryPointKey then
            entryPointKey = a3.configKey
        end

        ;(v1:andThen(function(a1_2)
            -- Line: 243
            -- upvalues: userRsvp (val), entryPointKey (val), FFlagEventRsvpPushUpsellEnabled (upval), u57 (upval)
            -- upvalues: a3 (val), handleGoingWithPushUpsell (upval), u82 (val), eventId (val), u79 (val), a1 (val)
            -- upvalues: a2 (val), actionParams (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            -- upvalues: showRsvpSuccessToast (upval)
            if userRsvp == true and entryPointKey then
                local v1 = a1_2 and a1_2.shouldSeeNotificationsUpsellModal == true

                if FFlagEventRsvpPushUpsellEnabled and u57[a3.appPage] then
                    handleGoingWithPushUpsell(u82, eventId, entryPointKey, v1, u79, a1, a2, a3)
                    return
                end

                local notificationsModalIdentifier = actionParams.notificationsModalIdentifier

                if v1 and notificationsModalIdentifier then
                    a3.dependencies.dispatch(
                        SetCentralOverlay(
                            CentralOverlayType.SduiOverlay,
                            {
                                configKey = a3.configKey,
                                identifier = notificationsModalIdentifier,
                                appPage = a3.appPage,
                            }
                        )
                    )
                    return
                end

                local v2 = u82.getExperienceEventInfo(eventId)
                local data = v2 and v2.data and v2.data(false)

                if not data then
                    return
                end

                local title = data.title
                local v3 = u82.calculateDerivedField("formattedStartDate", data, false, a3.dependencies.localization)

                if title and v3 and data.userRsvp then
                    showRsvpSuccessToast(a3, entryPointKey, title, v3)
                end
            end
        end)):catch(function() -- Line: 295
            return nil
        end)
    end
end