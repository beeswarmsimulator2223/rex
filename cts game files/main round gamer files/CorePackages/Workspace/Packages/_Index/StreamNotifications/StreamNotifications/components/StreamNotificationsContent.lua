-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.StreamNotificationsContent
-- Decompile time: 221.16 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local components = StreamNotifications.components
local Parent = StreamNotifications.Parent
local constants = require(StreamNotifications.constants)
local Cryo = require(Parent.Cryo)
local u25 = (require(Parent.Analytics)).AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))
local SessionService = game:GetService("SessionService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local EmptyNotifications = require(components.EmptyNotifications)
local MetaActionsMenu = require(components.MetaActionsMenu)
local StreamNotificationAnimationWrapper = require(components.StreamNotificationAnimationWrapper)
local StreamNotificationBundleWrapper = require(components.StreamNotificationBundleWrapper)
local StreamNotificationsContentPage = require(components.StreamNotificationsContentPage)
local fetchStreamNotificationsContentPage = require(StreamNotifications.ContentPage.fetchStreamNotificationsContentPage)
local usePushPermissionClientAttributes = require(StreamNotifications.ContentPage.usePushPermissionClientAttributes)
local StreamPromptsBannerSlot = require(StreamNotifications.StreamPromptsBannerSlot)
local React = require(Parent.React)
local NotificationsCommon = require(Parent.NotificationsCommon)
local JoinExperience = NotificationsCommon.JoinExperience
local type = NotificationsCommon.type
local NotificationHelper = NotificationsCommon.NotificationHelper
local FFlagNotificationDeeplinkTapListenersEnabled = NotificationsCommon.FFlagNotificationDeeplinkTapListenersEnabled
local DeeplinkTapListeners = if not FFlagNotificationDeeplinkTapListenersEnabled then
    nil
else
    NotificationsCommon.DeeplinkTapListeners
local EnumStreamNotificationsDisplayState = require(StreamNotifications.EnumStreamNotificationsDisplayState)
local EnumStreamNotificationsLoadingMoreState = require(StreamNotifications.EnumStreamNotificationsLoadingMoreState)
local HttpRequest = require(Parent.HttpRequest)
local u113 = HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
    maxRetryCount = if not (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("StreamNotificationsContentHttpRetryCount", 4),
})
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local useStyle = UIBlox.Core.Style.useStyle
local useClientTriggerEventHandler = require(StreamNotifications.eventHandler.useClientTriggerEventHandler)
local getStreamNotifications = require(StreamNotifications.utils.getStreamNotifications)
local clearUnreadNotifications = require(StreamNotifications.utils.clearUnreadNotifications)
local postNotificationsApi = require(StreamNotifications.utils.postNotificationsApi)
local postReportNotification = require(StreamNotifications.utils.postReportNotification)
local reportEvent = require(StreamNotifications.utils.reportEvent)
local sortNotifications = require(StreamNotifications.utils.sortNotifications)
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local analyticsConstants = require(StreamNotifications.analytics.analyticsConstants)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local u189 = game:DefineFastFlag("LuaAppNewStreamNotificationsLogFix", false)
local FFlagStreamNotificationFixInitialPageFill = require(StreamNotifications.Flags.FFlagStreamNotificationFixInitialPageFill)
local FFlagStreamNotificationsSduiContentPage = require(StreamNotifications.Flags.FFlagStreamNotificationsSduiContentPage)
local SharedFlags_3 = require(Parent.SharedFlags)
local GetFStringPCGDKFilteredNotificationTypes = SharedFlags_3.GetFStringPCGDKFilteredNotificationTypes
local FFlagStreamNotificationsStandardizeClickEvents = SharedFlags_3.FFlagStreamNotificationsStandardizeClickEvents
local FFlagStreamNotificationImpressionLogging = SharedFlags_3.FFlagStreamNotificationImpressionLogging
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags_3.FFlagNotificationStreamPromptsHandlerEnabled
local FrameBoundsImpressionsTracker = require(Parent.Impressions).FrameBoundsImpressionsTracker

local function GetIsFriendCommunicationRestricted() -- Line: 87; upvalues: ThirdPartyUserService (val)
    return ThirdPartyUserService
        and ThirdPartyUserService:IsChatRestrictionSupported()
            and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                ~= Enum.ChatRestrictionStatus.NotRestricted
end

local StreamNotificationDropdownExperimentation = require(StreamNotifications.StreamNotificationDropdownExperimentation)

local function createImpressionSignal() -- Line: 123
    local BindableEvent = Instance.new("BindableEvent")
    return {
        connect = function(a1, a2) -- Line: 126; upvalues: BindableEvent (val)
            return BindableEvent.Event:Connect(a2)
        end,
        fire = function() -- Line: 129; upvalues: BindableEvent (val)
            BindableEvent:Fire()
        end,
        destroy = function() -- Line: 132; upvalues: BindableEvent (val)
            BindableEvent:Destroy()
        end,
    }
end

return function(a1)
    -- Line: 138
    -- upvalues: useStyle (val), StreamNotificationDropdownExperimentation (val), useDispatch (val)
    -- upvalues: useClientTriggerEventHandler (val), React (val), EnumStreamNotificationsDisplayState (val)
    -- upvalues: EnumStreamNotificationsLoadingMoreState (val), FFlagStreamNotificationImpressionLogging (val)
    -- upvalues: createImpressionSignal (val), UserInputService (val), constants (val)
    -- upvalues: FFlagStreamNotificationsSduiContentPage (val), FFlagNotificationStreamPromptsHandlerEnabled (val)
    -- upvalues: usePushPermissionClientAttributes (val), fetchStreamNotificationsContentPage (val)
    -- upvalues: getStreamNotifications (val), u113 (val), sortNotifications (val)
    -- upvalues: GetFStringPCGDKFilteredNotificationTypes (val), ThirdPartyUserService (val)
    -- upvalues: FFlagStreamNotificationFixInitialPageFill (val), Cryo (val), NotificationHelper (val)
    -- upvalues: EventStream (val), analyticsConstants (val), FFlagStreamNotificationsStandardizeClickEvents (val)
    -- upvalues: clearUnreadNotifications (val), postReportNotification (val), OpenDynamicAbuseReport (val)
    -- upvalues: AbuseVector (val), CloseCentralOverlay (val), u189 (val), type (val)
    -- upvalues: FFlagNotificationDeeplinkTapListenersEnabled (val), DeeplinkTapListeners (val), JoinExperience (val)
    -- upvalues: SessionService (val), reportEvent (val), u25 (val), postNotificationsApi (val)
    -- upvalues: NotificationsCommon (val), MetaActionsMenu (val), Loading (val), IconSize (val)
    -- upvalues: StreamNotificationsContentPage (val), StreamNotificationBundleWrapper (val)
    -- upvalues: StreamNotificationAnimationWrapper (val), EmptyNotifications (val), StreamPromptsBannerSlot (val)
    -- upvalues: GuiService (val), FrameBoundsImpressionsTracker (val)
    -- types: a1: table
    local v1
    local v2 = useStyle()
    local u5 = StreamNotificationDropdownExperimentation.getDropdownEnabled()
    local u7 = useDispatch()
    local u9 = useClientTriggerEventHandler()
    local u13, u14 = React.useState({})
    local u18, u19 = React.useState(nil)
    local u24, u25_2 = React.useState(EnumStreamNotificationsDisplayState.Initializing)
    local u26 = nil
    local u27 = nil
    local u28 = nil
    local showOverlay = a1.showOverlay

    if not showOverlay then
        function showOverlay(a1) -- Line: 159; types: a1: boolean
        end
    end

    local u35 = React.useRef(EnumStreamNotificationsLoadingMoreState.Loading)
    local v3, u41 = React.useState(EnumStreamNotificationsLoadingMoreState.Loading)
    local u45 = React.useRef(0)
    local u49 = React.useRef({})
    local u53 = React.useRef(0)
    local v4 = React.useRef(nil)
    local u66 = React.useRef(if not FFlagStreamNotificationImpressionLogging then nil else createImpressionSignal())
    local Y = if not UserInputService.StatusBarSize then 0 else UserInputService.StatusBarSize.Y
    local u77 = constants.Modal.HeaderHeight + Y
    local v5 = {u13}
    local u86 = React.useMemo(
        function() -- Line: 179; upvalues: FFlagStreamNotificationImpressionLogging (upval), u13 (val)
            local bundleKey, v1, v2

            if not FFlagStreamNotificationImpressionLogging then
                return {byNotificationId = {}, byIndex = {}}
            end

            local v3 = {}
            local v4 = {}
            local v5 = {}

            for i, v in ipairs(u13) do
                if v.notificationSourceType == "Sendr" then
                    bundleKey = v.content.bundleKey
                    v2 = nil

                    if bundleKey and bundleKey ~= "" then
                        v2 = (v5[bundleKey] or 0) + 1
                        v5[bundleKey] = v2
                    end

                    v1 = {impressionIndex = i, bundlePosition = v2, notification = v}
                    v4[i] = v1

                    if v.id then
                        v3[v.id] = v1
                    end
                end
            end

            return {byNotificationId = v3, byIndex = v4}
        end,
        v5
    )
    local u89 = if FFlagStreamNotificationsSduiContentPage then
        usePushPermissionClientAttributes()
    else
        if not FFlagNotificationStreamPromptsHandlerEnabled then nil else usePushPermissionClientAttributes()

    React.useEffect(
        function() -- Line: 222; upvalues: u26 (ref)
            u26()
        end,
        {}
    )

    local v6 = {u89}
    React.useEffect(
        function()
            -- Line: 226
            -- upvalues: FFlagStreamNotificationsSduiContentPage (upval), u89 (val)
            -- upvalues: fetchStreamNotificationsContentPage (upval)
            if FFlagStreamNotificationsSduiContentPage and u89 ~= nil then
                fetchStreamNotificationsContentPage(u89)
            end
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 233; upvalues: FFlagStreamNotificationImpressionLogging (upval), u66 (val)
            if not FFlagStreamNotificationImpressionLogging then
                return
            end

            return function() -- Line: 237; upvalues: u66 (upval)
                if u66.current then
                    u66.current:destroy()
                end
            end
        end,
        {}
    )

    function v5(a1) -- Line: 244; upvalues: u35 (val), u41 (val); types: a1: string
        u35.current = a1
        u41(a1)
    end

    function u26()
        -- Line: 249
        -- upvalues: u35 (val), EnumStreamNotificationsLoadingMoreState (upval), u41 (val)
        -- upvalues: getStreamNotifications (upval), u113 (upval), constants (upval), u45 (val)
        -- upvalues: sortNotifications (upval), GetFStringPCGDKFilteredNotificationTypes (upval)
        -- upvalues: ThirdPartyUserService (upval), FFlagStreamNotificationFixInitialPageFill (upval), u49 (val)
        -- upvalues: u53 (val), u14 (val), Cryo (upval), NotificationHelper (upval), EventStream (upval)
        -- upvalues: analyticsConstants (upval), FFlagStreamNotificationsStandardizeClickEvents (upval), u25_2 (val)
        -- upvalues: EnumStreamNotificationsDisplayState (upval), clearUnreadNotifications (upval), u26 (ref), u13 (val)
        if u35.current == EnumStreamNotificationsLoadingMoreState.NoMoreNotifications then
            return
        end

        local Loading = EnumStreamNotificationsLoadingMoreState.Loading
        u35.current = Loading

        u41(Loading)

        ;((getStreamNotifications(u113, constants.DefaultMaxRows, u45.current)):andThen(function(a1)
            -- Line: 257
            -- upvalues: sortNotifications (upval), GetFStringPCGDKFilteredNotificationTypes (upval)
            -- upvalues: ThirdPartyUserService (upval), FFlagStreamNotificationFixInitialPageFill (upval), u49 (upval)
            -- upvalues: u53 (upval), u14 (upval), Cryo (upval), EnumStreamNotificationsLoadingMoreState (upval)
            -- upvalues: u35 (upval), u41 (upval), NotificationHelper (upval), EventStream (upval)
            -- upvalues: analyticsConstants (upval), constants (upval)
            -- upvalues: FFlagStreamNotificationsStandardizeClickEvents (upval), u25_2 (upval)
            -- upvalues: EnumStreamNotificationsDisplayState (upval), clearUnreadNotifications (upval), u113 (upval)
            -- upvalues: u45 (upval), u26 (upval), u13 (upval)
            local v1 = sortNotifications(a1)
            local v2 = GetFStringPCGDKFilteredNotificationTypes()
            local v3 = {}

            for i, v in ipairs(v1) do
                if not v2[v.content.notificationType]
                    or not ThirdPartyUserService
                    or not ThirdPartyUserService:IsChatRestrictionSupported()
                    or not (ThirdPartyUserService.FriendCommunicationRestrictionStatus
                        ~= Enum.ChatRestrictionStatus.NotRestricted) then
                    table.insert(v3, v)
                end
            end

            local u64 = v3

            if not u64 or not (#u64 > 0) then
                local NoMoreNotifications = EnumStreamNotificationsLoadingMoreState.NoMoreNotifications
                u35.current = NoMoreNotifications

                u41(NoMoreNotifications)
            else
                local clientEventsPayload, fetched, fireEvent, join, notificationRetrieved, v4

                if FFlagStreamNotificationFixInitialPageFill then
                    local bundleKey, id, v5

                    for i2, i3 in ipairs(u64) do
                        if i3.notificationSourceType == "Sendr" then
                            bundleKey = i3.content.bundleKey
                            id = if not bundleKey then
                                i3.id
                            else
                                if bundleKey == "" then i3.id else bundleKey

                            if id and not u49.current[id] then
                                u49.current[id] = true
                                v5 = u53
                                v5.current = v5.current + 1
                            end
                        end
                    end
                end

                u14(function(a1) -- Line: 293; upvalues: Cryo (upval), u64 (ref)
                    return (Cryo.List.join(a1, u64))
                end)

                local Default = EnumStreamNotificationsLoadingMoreState.Default
                u35.current = Default

                u41(Default)

                for i4, j in ipairs(u64) do
                    fireEvent = NotificationHelper.fireEvent
                    fetched = analyticsConstants.Context.fetched
                    notificationRetrieved = analyticsConstants.EventNames.notificationRetrieved
                    join = Cryo.Dictionary.join
                    clientEventsPayload = j.content.clientEventsPayload or {}
                    v4 = {
                        sendrVersion = constants.SENDRVersion,
                        notificationType = j.content.notificationType or nil,
                        notificationId = j.id or nil,
                        notificationState = FFlagStreamNotificationsStandardizeClickEvents and j.content.currentState
                            or nil,
                    }

                    fireEvent(EventStream, fetched, notificationRetrieved, join(clientEventsPayload, v4))
                end
            end

            u25_2(EnumStreamNotificationsDisplayState.Default)
            clearUnreadNotifications(u113)

            u45.current = (tonumber(u45.current) or 0) + constants.DefaultMaxRows

            if not FFlagStreamNotificationFixInitialPageFill then
                if u13 and #u13 < constants.DefaultMaxRows then
                    u26()
                end
            elseif u53.current < constants.DefaultMaxRows then
                u26()
            end
        end)):catch(function(a1) -- Line: 330; upvalues: u25_2 (upval), EnumStreamNotificationsDisplayState (upval)
            u25_2(EnumStreamNotificationsDisplayState.ErrorRetrieving)
        end)
    end

    local function u151(a1_2, a2)
        -- Line: 335
        -- upvalues: u5 (val), a1 (val), postReportNotification (upval), u113 (upval), u27 (ref), u25_2 (val)
        -- upvalues: EnumStreamNotificationsDisplayState (upval), u7 (val), OpenDynamicAbuseReport (upval)
        -- upvalues: AbuseVector (upval), CloseCentralOverlay (upval)
        -- types: a1_2: string
        if u5 then
            a1.displayStream(false)
        end

        local function v1()
            -- Line: 361
            -- upvalues: u5 (upval), a1 (upval), u25_2 (upval), EnumStreamNotificationsDisplayState (upval)
            if not u5 then
                a1.setDisplayScreenGuiEnabled(true)
            else
                a1.displayStream(true)
            end

            u25_2(EnumStreamNotificationsDisplayState.Default)
        end

        u7(
            OpenDynamicAbuseReport({
                abuseVector = AbuseVector.Notifications,
                targetId = a2.id,
                onSubmit = function()
                    -- Line: 347
                    -- upvalues: postReportNotification (upval), u113 (upval), a2 (val), u27 (upval), a1_2 (val)
                    -- upvalues: u5 (upval), a1 (upval), u25_2 (upval), EnumStreamNotificationsDisplayState (upval)
                    ((postReportNotification(u113, a2.id)):andThen(function(a1) -- Line: 349
                    end)):catch(function(a1) -- Line: 350
                    end)

                    u27(a1_2, a2)

                    if not u5 then
                        a1.setDisplayScreenGuiEnabled(true)
                    end

                    u25_2(EnumStreamNotificationsDisplayState.Default)
                end,
                onClose = function()
                    -- Line: 373
                    -- upvalues: u7 (upval), CloseCentralOverlay (upval), u5 (upval), a1 (upval), u25_2 (upval)
                    -- upvalues: EnumStreamNotificationsDisplayState (upval)
                    u7(CloseCentralOverlay())

                    if not u5 then
                        a1.setDisplayScreenGuiEnabled(true)
                    else
                        a1.displayStream(true)
                    end

                    u25_2(EnumStreamNotificationsDisplayState.Default)
                end,
            })
        )
    end

    function v6(a1) -- Line: 381; upvalues: u28 (ref), u13 (val), Cryo (upval), u14 (val); types: a1: string?
        u28()

        if u13 and a1 then
            u14(
                (Cryo.List.map(
                    u13,
                    function(a1_2) -- Line: 384; upvalues: a1 (val)
                        if a1_2.id == a1 then
                            a1_2.dismiss = true
                        end

                        return a1_2
                    end
                ))
            )
        end
    end

    local u181 = React.useCallback(function(a1)
        -- Line: 395
        -- upvalues: u13 (val), Cryo (upval), u14 (val)
        -- types: a1: string
        if u13 and a1 then
            u14(
                (Cryo.List.filter(
                    u13,
                    function(a1_2) -- Line: 397; upvalues: a1 (val)
                        local v1 = false

                        if a1_2.id ~= a1 then
                            v1 = a1_2.dismiss ~= true
                        end

                        return v1
                    end
                ))
            )
        end
    end)
    local v7 = {u86}
    local v8 = React.useCallback(
        function(a1)
            -- Line: 406
            -- upvalues: FFlagStreamNotificationImpressionLogging (upval), u86 (val), NotificationHelper (upval)
            -- upvalues: EventStream (upval), analyticsConstants (upval), Cryo (upval), constants (upval)
            -- upvalues: FFlagStreamNotificationsStandardizeClickEvents (upval)
            -- types: a1: table
            local clientEventsPayload, fireEvent, impression, join, notification, notificationImpression, v1, v2

            if not FFlagStreamNotificationImpressionLogging then
                return
            end

            for i, v in ipairs(a1) do
                v2 = u86.byIndex[v]
                notification = if not v2 then nil else v2.notification

                if notification then
                    fireEvent = NotificationHelper.fireEvent
                    impression = analyticsConstants.Context.impression
                    notificationImpression = analyticsConstants.EventNames.notificationImpression
                    join = Cryo.Dictionary.join
                    clientEventsPayload = notification.content.clientEventsPayload or {}
                    v1 = {
                        sendrVersion = constants.SENDRVersion,
                        notificationType = notification.content.notificationType or nil,
                        notificationId = notification.id or nil,
                        notificationState = FFlagStreamNotificationsStandardizeClickEvents
                            and notification.content.currentState
                            or nil,
                        bundlePosition = v2.bundlePosition or nil,
                        bundleKey = notification.content.bundleKey or nil,
                    }

                    fireEvent(EventStream, impression, notificationImpression, join(clientEventsPayload, v1))
                end
            end
        end,
        v7
    )
    local u208 = React.useCallback(function(a1_2, a2)
        -- Line: 436
        -- upvalues: u18 (val), u19 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
        -- upvalues: Cryo (upval), FFlagStreamNotificationsStandardizeClickEvents (upval), u189 (upval)
        -- upvalues: constants (upval), type (upval), FFlagNotificationDeeplinkTapListenersEnabled (upval)
        -- upvalues: DeeplinkTapListeners (upval), JoinExperience (upval), a1 (val), SessionService (upval)
        -- upvalues: reportEvent (upval), u25 (upval), postNotificationsApi (upval), u113 (upval), u27 (ref), u28 (ref)
        -- upvalues: u25_2 (val), EnumStreamNotificationsDisplayState (upval), u151 (val), u13 (val), u14 (val)
        -- upvalues: u9 (val)
        local u218 = a2

        if not u218 then
            u218 = u18
        end

        u19(u218)

        local fireEvent = NotificationHelper.fireEvent
        local click = analyticsConstants.Context.click
        local v1 = a1_2.eventName or ""
        local join = Cryo.Dictionary.join
        local clientEventsPayload = a1_2.clientEventsPayload or {}
        local v2 = {
            notifType = if not FFlagStreamNotificationsStandardizeClickEvents then
                if not u189 then
                    nil
                else
                    u218 and u218.content and u218.content.notificationType
            else
                nil,
            notifId = if not FFlagStreamNotificationsStandardizeClickEvents then
                if not u189 then nil else u218 and u218.id
            else
                nil,
            notificationType = if not FFlagStreamNotificationsStandardizeClickEvents then
                nil
            else
                u218 and u218.content and u218.content.notificationType,
            notificationId = if not FFlagStreamNotificationsStandardizeClickEvents then nil else u218 and u218.id,
            notificationState = if not FFlagStreamNotificationsStandardizeClickEvents then
                nil
            else
                u218 and u218.content and u218.content.currentState,
            visualItemType = a1_2.visualItemType or nil,
            visualItemName = a1_2.visualItemName or nil,
            sendrVersion = constants.SENDRVersion,
        }

        fireEvent(EventStream, click, v1, join(clientEventsPayload, v2))

        if a1_2.actions and #a1_2.actions > 0 and u218 then
            local content_4, id_4, notify

            for i, v in ipairs(a1_2.actions) do
                if v.actionType then
                    if v.actionType == type.ActionTypeEnum.Deeplink then
                        if FFlagNotificationDeeplinkTapListenersEnabled then
                            notify = DeeplinkTapListeners.notify
                            v2 = {source = "stream", isInExperience = false}
                            content_4 = u218.content and u218.content.notificationType
                            v2.notificationType = content_4
                            v2.notificationId = u218.id
                            v2.url = v.path or ""

                            notify(v2)
                        end

                        if JoinExperience(v.path, false) then
                            a1.displayStream(false)
                            SessionService:SetSession(constants.StreamSessionStructuralIdentifier.Level1, constants.StreamSessionStructuralIdentifier.StreamNotification, constants.StreamSessionStructuralIdentifier.StreamNotification)
                            SessionService:SetMetadata(constants.StreamSessionStructuralIdentifier.StreamNotification, constants.StreamSessionStructuralIdentifier.DeleteOnGameLeave, "True")

                            reportEvent(
                                u25,
                                {
                                    action_type = v.actionType,
                                    delivery_channel = constants.DeliveryChannel,
                                    notification_type = u218.notificationSourceType,
                                    notification_id = u218.id,
                                }
                            )
                        end
                    elseif v.actionType == type.ActionTypeEnum.NotificationApi then
                        id_4 = u218 and u218.id or nil
                        v2 = v.path or nil

                        ;((postNotificationsApi(u113, id_4, v2)):andThen(function(a1)
                            -- Line: 519
                            -- upvalues: v (val), u27 (upval), u218 (val)
                            if v.nextState ~= nil and v.nextState ~= "" then
                                u27(v.nextState, u218)
                            end
                        end)):catch(function(a1) -- Line: 524
                        end)

                        u28()
                    elseif v.actionType == type.ActionTypeEnum.Report then
                        u25_2(EnumStreamNotificationsDisplayState.AbuseReport)
                        u151(v.nextState, u218)
                    elseif v.actionType == type.ActionTypeEnum.Dismiss then
                        local id = u218.id
                        u28()

                        if u13 and id then
                            u14(
                                (Cryo.List.map(
                                    u13,
                                    function(a1) -- Line: 384; upvalues: id (val)
                                        if a1.id == id then
                                            a1.dismiss = true
                                        end

                                        return a1
                                    end
                                ))
                            )
                        end
                    elseif v.actionType == type.ActionTypeEnum.ClientTrigger then
                        if v.path == "TrustedContactsDoubleOptInModal" then
                            a1.displayStream(false)
                        end

                        u9(
                            v.path,
                            {
                                clientEventsPayload = u218.content.clientEventsPayload,
                                callback = function() -- Line: 545; upvalues: u27 (upval), v (val), u218 (val)
                                    u27(v.nextState, u218)
                                end,
                            }
                        )
                    end
                end
            end
        end
    end)

    local function u209(a1)
        -- Line: 556
        -- upvalues: u19 (val), u25_2 (val), EnumStreamNotificationsDisplayState (upval), NotificationHelper (upval)
        -- upvalues: EventStream (upval), analyticsConstants (upval), NotificationsCommon (upval), constants (upval)
        -- upvalues: FFlagStreamNotificationsStandardizeClickEvents (upval)
        u19(a1)
        u25_2(EnumStreamNotificationsDisplayState.MetaActions)

        local fireEvent = NotificationHelper.fireEvent
        local click = analyticsConstants.Context.click
        local openMetaActions = analyticsConstants.EventNames.openMetaActions
        local v1 = {
            visualItemType = NotificationsCommon.type.VisualItemTypeEnum.MetaAction,
            sendrVersion = constants.SENDRVersion,
        }
        v1.notificationState = FFlagStreamNotificationsStandardizeClickEvents
            and a1 and a1.content and a1.content.currentState
            or nil

        fireEvent(EventStream, click, openMetaActions, v1)
    end

    function u28()
        -- Line: 578
        -- upvalues: showOverlay (val), u19 (val), u24 (val), EnumStreamNotificationsDisplayState (upval)
        -- upvalues: NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
        -- upvalues: NotificationsCommon (upval), constants (upval), u25_2 (val)
        showOverlay(true)
        u19(nil)

        if u24 == EnumStreamNotificationsDisplayState.MetaActions then
            NotificationHelper.fireEvent(
                EventStream,
                analyticsConstants.Context.click,
                analyticsConstants.EventNames.closeMetaActions,
                {
                    visualItemType = NotificationsCommon.type.VisualItemTypeEnum.MetaAction,
                    sendrVersion = constants.SENDRVersion,
                }
            )
        end

        u25_2(EnumStreamNotificationsDisplayState.Default)
    end

    function u27(a1, a2) -- Line: 595; upvalues: u13 (val), u14 (val); types: a1: string
        local v1 = {}

        if u13 and a2 then
            local v2, v3 = a2, a1

            for i, v in ipairs(u13) do
                if v.id == v2.id then
                    v.content.currentState = v3
                end

                table.insert(v1, v)
            end
        end

        u14(v1)
    end

    local v9 = {u24, u18}
    local v10 = React.useMemo(
        function()
            -- Line: 611
            -- upvalues: React (upval), MetaActionsMenu (upval), u24 (val), u18 (val), a1 (val), u208 (val), u28 (ref)
            return React.createElement(
                MetaActionsMenu,
                {
                    displayState = u24,
                    activeNotification = u18,
                    isSmallScreen = a1.isSmallScreen,
                    handleActions = u208,
                    closeNotificationDisplay = u28,
                }
            )
        end,
        v9
    )
    local v11 = {u13, u24, v3, u5, u86}
    local v12 = React.useMemo(
        function()
            -- Line: 621
            -- upvalues: u24 (val), EnumStreamNotificationsDisplayState (upval), React (upval), Loading (upval)
            -- upvalues: IconSize (upval), u13 (val), u5 (val), constants (upval)
            -- upvalues: FFlagStreamNotificationsSduiContentPage (upval), StreamNotificationsContentPage (upval)
            -- upvalues: StreamNotificationBundleWrapper (upval), u181 (val), u208 (val), u209 (val)
            -- upvalues: FFlagStreamNotificationImpressionLogging (upval), u86 (val)
            -- upvalues: StreamNotificationAnimationWrapper (upval), u35 (val)
            -- upvalues: EnumStreamNotificationsLoadingMoreState (upval), u77 (val), EmptyNotifications (upval)
            if u24 == EnumStreamNotificationsDisplayState.Initializing then
                return React.createElement(
                    Loading,
                    {
                        size = IconSize.Large,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                    }
                )
            end

            if u13 then
                local v1 = #u13

                if v1 > 0 then
                    local bundleKey, bundleKey_2, createElement_7, createElement_8, id, v2, v3, v4
                    v1 = {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                Padding = if not u5 then
                                    nil
                                else
                                    UDim.new(0, constants.Dropdown.CardGap),
                            }
                        ),
                    }

                    if u5 then
                        v1.UIPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingRight = UDim.new(0, constants.Dropdown.ScrollBarThickness),
                            }
                        )
                    end

                    if FFlagStreamNotificationsSduiContentPage then
                        v1.SduiContentPage = React.createElement(
                            StreamNotificationsContentPage,
                            {LayoutOrder = 0}
                        )
                    end

                    local v5 = false
                    local v6 = {}

                    for i, v in ipairs(u13) do
                        if v.notificationSourceType == "Sendr" then
                            v5 = true
                            bundleKey_2 = v.content.bundleKey

                            if bundleKey_2 and bundleKey_2 ~= "" then
                                if not v6[bundleKey_2] then
                                    v6[bundleKey_2] = {v}
                                else
                                    table.insert(v6[bundleKey_2], v)
                                end
                            end
                        end
                    end

                    for i2, i3 in ipairs(u13) do
                        if i3.notificationSourceType == "Sendr" then
                            bundleKey = i3.content.bundleKey

                            if not bundleKey or bundleKey == "" then
                                v4 = if not FFlagStreamNotificationImpressionLogging then
                                    nil
                                else
                                    u86.byNotificationId[i3.id]
                                id = i3.id
                                createElement_8 = React.createElement
                                v3 = {
                                    collapsed = false,
                                    layoutOrder = i2,
                                    notification = i3,
                                    finishDismissNotification = u181,
                                    handleActions = u208,
                                    openMetaActions = u209,
                                }
                                v3.impressionsTag = if not FFlagStreamNotificationImpressionLogging then
                                    nil
                                else
                                    "StreamNotificationImpression"
                                v3.impressionIndex = FFlagStreamNotificationImpressionLogging
                                    and v4 and v4.impressionIndex
                                    or nil
                                v1[id] = (createElement_8(
                                    StreamNotificationAnimationWrapper,
                                    v3,
                                    {}
                                ))
                            else
                                v4 = #v6[bundleKey]

                                if not (v4 > 1) then
                                    v4 = if not FFlagStreamNotificationImpressionLogging then
                                        nil
                                    else
                                        u86.byNotificationId[i3.id]
                                    id = i3.id
                                    createElement_8 = React.createElement
                                    v3 = {
                                        collapsed = false,
                                        layoutOrder = i2,
                                        notification = i3,
                                        finishDismissNotification = u181,
                                        handleActions = u208,
                                        openMetaActions = u209,
                                    }
                                    v3.impressionsTag = if not FFlagStreamNotificationImpressionLogging then
                                        nil
                                    else
                                        "StreamNotificationImpression"
                                    v3.impressionIndex = FFlagStreamNotificationImpressionLogging
                                        and v4 and v4.impressionIndex
                                        or nil
                                    v1[id] = (createElement_8(
                                        StreamNotificationAnimationWrapper,
                                        v3,
                                        {}
                                    ))
                                elseif not v1[bundleKey] then
                                    createElement_7 = React.createElement
                                    v2 = {
                                        layoutOrder = i2,
                                        notifications = v6[bundleKey],
                                        finishDismissNotification = u181,
                                        handleActions = u208,
                                        openMetaActions = u209,
                                        impressionsTag = if not FFlagStreamNotificationImpressionLogging then
                                            nil
                                        else
                                            "StreamNotificationImpression",
                                        impressionMetadataByNotificationId = if not FFlagStreamNotificationImpressionLogging then
                                            nil
                                        else
                                            u86.byNotificationId,
                                    }
                                    v1[bundleKey] = (createElement_7(
                                        StreamNotificationBundleWrapper,
                                        v2,
                                        {}
                                    ))
                                end
                            end
                        end
                    end

                    if u35.current == EnumStreamNotificationsLoadingMoreState.Loading then
                        v1.LoadingMore = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = (1 / 0),
                                Size = UDim2.new(1, 0, 0, constants.LoadingMoreNotifications.Size),
                            },
                            {
                                LoadingMoreSpinner = React.createElement(
                                    Loading,
                                    {
                                        size = IconSize.Small,
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                    }
                                ),
                            }
                        )
                    end

                    if v5 then
                        local createElement_6 = React.createElement
                        local v7 = {BackgroundTransparency = 1}
                        local v8 = if not u5 then
                            UDim2.new(1, 0, 0, -u77)
                        else
                            UDim2.new(1, 0, 0, 0)
                        v7.Size = v8
                        v7.AutomaticSize = Enum.AutomaticSize.Y

                        return createElement_6("Frame", v7, v1)
                    end
                end
            end

            if FFlagStreamNotificationsSduiContentPage then
                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                    {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            }
                        ),
                        SduiContentPage = React.createElement(
                            StreamNotificationsContentPage,
                            {LayoutOrder = 1}
                        ),
                        EmptyState = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                Size = UDim2.fromScale(1, 0),
                            },
                            {
                                UIFlexItem = React.createElement(
                                    "UIFlexItem",
                                    {FlexMode = Enum.UIFlexMode.Fill}
                                ),
                                EmptyNotifications = React.createElement(EmptyNotifications),
                            }
                        ),
                    }
                )
            end

            return React.createElement(EmptyNotifications)
        end,
        v11
    )

    function v9(a1)
        -- Line: 793
        -- upvalues: u24 (val), EnumStreamNotificationsDisplayState (upval)
        -- upvalues: FFlagStreamNotificationImpressionLogging (upval), u66 (val), constants (upval), u35 (val)
        -- upvalues: EnumStreamNotificationsLoadingMoreState (upval), u26 (ref)
        -- types: a1: userdata
        local Y = a1.AbsoluteCanvasSize.Y
        local Y_2 = a1.AbsoluteWindowSize.Y
        local Y_3 = a1.CanvasPosition.Y

        if Y_2 ~= 0 and Y ~= 0 and u24 == EnumStreamNotificationsDisplayState.Default then
            if FFlagStreamNotificationImpressionLogging and u66.current then
                u66.current:fire()
            end

            if Y - Y_2 - constants.LoadingMoreNotifications.TriggerDistance <= Y_3
                and u35.current == EnumStreamNotificationsLoadingMoreState.Default then
                u26()
            end
        end
    end

    v11 = v12

    if FFlagNotificationStreamPromptsHandlerEnabled then
        local createElement = React.createElement
        v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v13 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_3 = React.createElement
        local v14 = {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v15 = {}
        local createElement_4 = React.createElement
        local v16 = StreamPromptsBannerSlot.get()
        local v17 = {clientAttributes = u89}
        local CardGap = if not u5 then constants.DefaultPadding else constants.Dropdown.CardGap
        v17.bottomPadding = CardGap
        v15.Banner = createElement_4(v16, v17)
        v13.PromptsBanner = createElement_3("Frame", v14, v15)
        v13.Content = React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIFlexItem = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Grow}
                ),
                Notifications = v12,
            }
        )
        v11 = createElement("Frame", v1, v13)
    end

    local Y_2 = if not UserInputService.BottomBarSize then 0 else UserInputService.BottomBarSize.Y
    local bottom = if not GuiService:GetSafeZoneOffsets() then
        0
    else
        GuiService:GetSafeZoneOffsets().bottom
    v1 = if not a1.isSmallScreen then 0 else math.max(Y_2, bottom)

    if u5 then
        return (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                ClipsDescendants = true,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                MetaActionsOpen = React.createElement(
                    "TextButton",
                    {
                        Size = UDim2.new(1, 0, 1, 0),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Visible = u24 == EnumStreamNotificationsDisplayState.MetaActions,
                        BackgroundTransparency = v2.Theme.Overlay.Transparency,
                        BackgroundColor3 = v2.Theme.Overlay.Color,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = 2,
                        [React.Event.Activated] = u28,
                        ["BorderSizePixel"] = 0,
                        ["Selectable"] = false,
                    },
                    {v10}
                ),
                NotificationsList = React.createElement(
                    "ScrollingFrame",
                    {
                        Size = UDim2.new(1, 0, 0, (a1.dropdownHeight or constants.Dropdown.MaxHeight) - constants.Dropdown.HeaderMinHeight - constants.Dropdown.HeaderBodyGap),
                        CanvasSize = UDim2.new(1, 0, 0, 0),
                        BackgroundTransparency = 1,
                        ScrollBarThickness = constants.Dropdown.ScrollBarThickness,
                        BorderSizePixel = 0,
                        VerticalScrollBarInset = Enum.ScrollBarInset.None,
                        VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right,
                        ScrollBarImageColor3 = v2.Theme.UIEmphasis.Color,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ElasticBehavior = Enum.ElasticBehavior.Always,
                        ScrollingEnabled = u24 == EnumStreamNotificationsDisplayState.Default,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        [React.Change.CanvasPosition] = v9,
                        ["Selectable"] = false,
                    },
                    v11
                ),
            }
        ))
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0, 0),
            AnchorPoint = Vector2.new(0.5, 0),
        },
        {
            MetaActionsOpen = React.createElement(
                "TextButton",
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Visible = u24 == EnumStreamNotificationsDisplayState.MetaActions,
                    BackgroundTransparency = v2.Theme.Overlay.Transparency,
                    BackgroundColor3 = v2.Theme.Overlay.Color,
                    Text = "",
                    AutoButtonColor = false,
                    ZIndex = 2,
                    [React.Event.Activated] = u28,
                    ["BorderSizePixel"] = 0,
                    ["Selectable"] = false,
                },
                {v10}
            ),
            NotificationsList = React.createElement(
                "ScrollingFrame",
                {
                    ref = if not FFlagStreamNotificationImpressionLogging then nil else v4,
                    Size = UDim2.new(1, 0, 1, -(u77 + constants.DefaultPadding + v1)),
                    CanvasSize = UDim2.new(1, 0, 1, -(u77 + constants.DefaultPadding + v1)),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, u77),
                    AnchorPoint = Vector2.new(0, 0),
                    ScrollBarThickness = 4,
                    BorderSizePixel = 0,
                    VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                    VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right,
                    ScrollBarImageColor3 = v2.Theme.UIEmphasis.Color,
                    AutomaticCanvasSize = Enum.AutomaticSize.XY,
                    ElasticBehavior = Enum.ElasticBehavior.Always,
                    ScrollingEnabled = u24 == EnumStreamNotificationsDisplayState.Default,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    [React.Change.CanvasPosition] = v9,
                    ["Selectable"] = false,
                },
                v11
            ),
            ImpressionTracker = if not FFlagStreamNotificationImpressionLogging then
                nil
            else
                React.createElement(
                    FrameBoundsImpressionsTracker,
                    {
                        impressionsTag = "StreamNotificationImpression",
                        parentRef = v4,
                        scrollViewPositionChangedSignal = u66.current,
                        sendImpressions = v8,
                    }
                ),
        }
    ))
end