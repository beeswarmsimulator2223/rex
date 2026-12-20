-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.BuildEventReceiver
-- Decompile time: 12.26 ms

local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local NotificationService = game:GetService("NotificationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
local AdsCampaignNotification = require(BuildExperience.utils.AdsCampaignNotification)
local openDeepLink = require(Parent.BuildExperiencePlaytestLaunch.openDeepLink)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildAdUpsell = require(Parent.SharedFlags).FFlagBuildAdUpsell
local FFlagBuildExperienceLibrary = (require(Parent.SharedFlags)).FFlagBuildExperienceLibrary
local FFlagConnectionRelaunchBuildPlaytest = (require(Parent.SharedFlags)).FFlagConnectionRelaunchBuildPlaytest
local PlaytestRejoin = if FFlagBuildExperienceLibrary then
    require(Parent.BuildExperiencePlaytestLaunch.PlaytestRejoin)
else
    if not FFlagConnectionRelaunchBuildPlaytest then
        nil
    else
        require(Parent.BuildExperiencePlaytestLaunch.PlaytestRejoin)
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local useReportAppThemeToBuildLaunch = if not FFlagBuildExperienceLibraryAppTheme then
    nil
else
    require(BuildExperience.utils.useReportAppThemeToBuildLaunch)
local ResumeNotification = CreatorAgentChat.ResumeNotification
local LifecycleEvents = ToastNotification.LifecycleEvents
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
local ToastNotificationProtocolConstants = ToastNotificationsProtocol.ToastNotificationProtocolConstants

local function disconnect(a1) -- Line: 52
    if a1 == nil then
        return
    end

    if typeof(a1.Disconnect) == "function" then
        a1:Disconnect()
        return
    end

    if typeof(a1.disconnect) == "function" then
        a1:disconnect()
    end
end

local function decodeActionParams(a1) -- Line: 63; upvalues: HttpService (val)
    local visualItem = if typeof(a1) ~= "table" then nil else a1.visualItem
    local actionEventParams = if typeof(visualItem) ~= "table" then
        nil
    else
        visualItem.actionEventParams

    if typeof(actionEventParams) == "string" and actionEventParams ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, actionEventParams)

        if success and typeof(err) == "table" then
            local sessionId = err.sessionId

            if typeof(sessionId) == "string" and sessionId ~= "" then
                local kind = err.kind

                if kind ~= "turn_end" and kind ~= "local_tool_call" then
                    return nil
                end

                local universeId = err.universeId

                return {
                    kind = kind,
                    sessionId = sessionId,
                    universeId = if typeof(universeId) ~= "number" then nil else universeId,
                }
            end

            return nil
        end

        return nil
    end

    return nil
end

local function publishToast(a1)
    -- Line: 93
    -- upvalues: MessageBusService (val), ToastNotificationProtocolConstants (val), ResumeNotification (val)
    -- types: a1: table
    MessageBusService:Publish(ToastNotificationProtocolConstants.MESSAGE_DISPLAY_TOAST_NOTIF, (ResumeNotification.buildToastNotification(a1)))
end

local function sendResumeNotificationClick(a1, a2, a3, a4)
    -- Line: 100
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a1: table, a2: boolean, a3: string, a4: number?
    local v1 = {
        type = "creator_agent_resume",
        kind = a1.kind,
        destination = a3,
        isInExperience = if not a2 then "false" else "true",
    }
    sendBuildExperienceEvent(
        "NOTIFICATION_CLICK",
        {universeId = a1.universeId, placeId = a4, conversationId = a1.sessionId},
        v1
    )
end

local function routeToBuildChat(a1, a2, a3)
    -- Line: 119
    -- upvalues: getCurrentExperienceProject (val), FFlagBuildExperienceHomeTelemetry (val)
    -- upvalues: sendResumeNotificationClick (val), GetPlayButtonStore (val), openDeepLink (val)
    -- upvalues: ResumeNotification (val)
    -- types: a1: table, a2: boolean, a3: boolean
    if a2 and a3 then
        local v1 = getCurrentExperienceProject()

        if a1.universeId ~= nil and v1.universeId == a1.universeId then
            if FFlagBuildExperienceHomeTelemetry then
                sendResumeNotificationClick(a1, a2, "build_sheet", v1.placeId)
            end

            local v2 = GetPlayButtonStore()
            v2.setResumeTarget({
                universeId = a1.universeId,
                placeId = v1.placeId,
                sessionId = a1.sessionId,
            })

            v2.setIsActive(true)

            return
        end
    end

    if FFlagBuildExperienceHomeTelemetry then
        sendResumeNotificationClick(a1, a2, "deep_link", nil)
    end

    openDeepLink(ResumeNotification.getResumeDeepLink(a1), a2)
end

return function(a1)
    -- Line: 143
    -- upvalues: GetCreatorAgentResumeStore (val), React (val), RealtimeDelivery (val), NotificationService (val)
    -- upvalues: FFlagBuildExperienceLibraryAppTheme (val), useReportAppThemeToBuildLaunch (val), PlaytestRejoin (val)
    -- upvalues: FFlagBuildAdUpsell (val), AdsCampaignNotification (val), LifecycleEvents (val), openDeepLink (val)
    -- upvalues: default (val), ResumeNotification (val), MessageBusService (val)
    -- upvalues: ToastNotificationProtocolConstants (val), decodeActionParams (val), routeToBuildChat (val)
    -- types: a1: table
    local u2 = GetCreatorAgentResumeStore()
    local useMemo = React.useMemo
    local v1 = {a1.RobloxEventReceiver}
    local u8 = useMemo(
        function() -- Line: 145; upvalues: a1 (val), RealtimeDelivery (upval), NotificationService (upval)
            return a1.RobloxEventReceiver
                or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
        end,
        v1
    )
    local u11 = a1.isInExperience == true
    local u15 = a1.isBuildModeActive == true

    if FFlagBuildExperienceLibraryAppTheme then
        useReportAppThemeToBuildLaunch(not u11)
    end

    local v2 = {u11}
    React.useEffect(
        function() -- Line: 157; upvalues: PlaytestRejoin (upval), u11 (val)
            if PlaytestRejoin ~= nil and not u11 then
                return (PlaytestRejoin.listen())
            end

            return nil
        end,
        v2
    )

    if FFlagBuildAdUpsell then
        v2 = {u11}
        React.useEffect(
            function()
                -- Line: 162
                -- upvalues: AdsCampaignNotification (upval), LifecycleEvents (upval), openDeepLink (upval), u11 (val)
                -- upvalues: default (upval)
                return AdsCampaignNotification.connect(
                    LifecycleEvents,
                    function(a1) -- Line: 163; upvalues: openDeepLink (upval), u11 (upval)
                        openDeepLink(a1, u11)
                    end,
                    function(a1) -- Line: 165; upvalues: default (upval)
                        default:dismissNotification(a1)
                    end
                )
            end,
            v2
        )
    end

    v2 = {u8, u2}
    React.useEffect(
        function()
            -- Line: 171
            -- upvalues: u8 (val), ResumeNotification (upval), u2 (val), MessageBusService (upval)
            -- upvalues: ToastNotificationProtocolConstants (upval)
            local u6 = u8:observeEvent(
                ResumeNotification.CapRtnNamespace,
                function(a1)
                    -- Line: 172
                    -- upvalues: ResumeNotification (upval), u2 (upval), MessageBusService (upval)
                    -- upvalues: ToastNotificationProtocolConstants (upval)
                    local v1 = ResumeNotification.classifyRtnDetail(a1)

                    if v1 == nil then
                        return
                    end

                    local v2 = u2.getActiveTarget(false)

                    if ResumeNotification.targetMatchesNotification(v2, v1) then
                        return
                    end

                    MessageBusService:Publish(ToastNotificationProtocolConstants.MESSAGE_DISPLAY_TOAST_NOTIF, (ResumeNotification.buildToastNotification(v1)))
                end
            )
            return function() -- Line: 186; upvalues: u6 (val)
                if u6 == nil then
                    return
                end

                if typeof(u6.Disconnect) == "function" then
                    u6:Disconnect()
                    return
                end

                if typeof(u6.disconnect) == "function" then
                    u6:disconnect()
                end
            end
        end,
        v2
    )

    v2 = {u11, u15}
    React.useEffect(
        function()
            -- Line: 191
            -- upvalues: LifecycleEvents (upval), ResumeNotification (upval), decodeActionParams (upval)
            -- upvalues: default (upval), routeToBuildChat (upval), u11 (val), u15 (val)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                ResumeNotification.NotificationType,
                function(a1)
                    -- Line: 195
                    -- upvalues: ResumeNotification (upval), decodeActionParams (upval), default (upval)
                    -- upvalues: routeToBuildChat (upval), u11 (upval), u15 (upval)
                    if typeof(a1) == "table"
                        and a1.userActionType == "click"
                        and typeof(a1.visualItem) == "table"
                        and a1.visualItem.eventName == ResumeNotification.ResumeEventName
                        and typeof(a1.notificationData) == "table" then
                        local v1 = decodeActionParams(a1)

                        if v1 == nil then
                            return
                        end

                        default:dismissNotification(a1.notificationData.id)
                        routeToBuildChat(v1, u11, u15)
                    end
                end
            )
            return function() -- Line: 216; upvalues: u9 (val)
                u9()
            end
        end,
        v2
    )

    return nil
end