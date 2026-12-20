-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.ToastNotificationWrapper
-- Decompile time: 108.41 ms

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local TouchEnabled = UserInputService.TouchEnabled
local Parent_2 = script.Parent
local Components = Parent_2.Components
local context = Parent_2.context
local utils = Parent_2.utils
local Logger = require(Parent_2.Logger)
local toastNotificationHelper = require(utils.toastNotificationHelper)
local toastNotificationSessionizationHelper = require(utils.toastNotificationSessionizationHelper)
local Parent = Parent_2.Parent
local NotificationsCommon = require(Parent.NotificationsCommon)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useIsSpatial = Responsive.useIsSpatial
local ReactOtter = require(Parent.ReactOtter)
local LifecycleEvents = require(script.Parent.utils.LifecycleEvents)
local ToastNotificationProtocol = require(Parent.ToastNotificationsProtocol).ToastNotificationProtocol
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local SharedFlags = require(Parent.SharedFlags)
local analyticsService = require(Parent_2.analytics.analyticsService)
local NotificationCardProvider = require(context.NotificationCardProvider)
local NotificationCard = require(Components.NotificationCard)
local ToastNotificationSnoozeMenu = require(Components.ToastNotificationSnoozeMenu)
local DeeplinkConfirmationModal = NotificationsCommon.DeeplinkConfirmationModal
local SwipeDetectionWrapper = require(Components.SwipeDetectionWrapper)
local ToastVRWrapper = require(Components.ToastVRWrapper)
local ClientNotificationWrapper = require(Components.ClientNotificationWrapper)
local useKeyCodeHold = require(Components.useKeyCodeHold)
local type_2 = require(Parent_2.type)
local constants = require(Parent_2.constants)
local JoinExperience = NotificationsCommon.JoinExperience
local FFlagNotificationDeeplinkTapListenersEnabled = NotificationsCommon.FFlagNotificationDeeplinkTapListenersEnabled
local DeeplinkTapListeners = if not FFlagNotificationDeeplinkTapListenersEnabled then
    nil
else
    NotificationsCommon.DeeplinkTapListeners
local SpringAnimatedItem = UIBlox.Utility.SpringAnimatedItem
local u137 = Images["icons/navigation/close"]
local GetFFlagEnableChatNewMessage = SharedFlags.GetFFlagEnableChatNewMessage
local u145 = game:DefineFastFlag("EnableNotificationsToastTTLFix", false)
local default = require(Parent_2.ToastNotificationSnoozeManager).default
local GetFStringPCGDKFilteredNotificationTypes = SharedFlags.GetFStringPCGDKFilteredNotificationTypes

local function GetIsFriendCommunicationRestricted() -- Line: 63; upvalues: ThirdPartyUserService (val)
    return ThirdPartyUserService
        and ThirdPartyUserService:IsChatRestrictionSupported()
            and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                ~= Enum.ChatRestrictionStatus.NotRestricted
end

local GetFFlagFilterSecurityAlertsVRToastEnabled = SharedFlags.GetFFlagFilterSecurityAlertsVRToastEnabled
local FFlagPioneerHideOtherGameInvites = SharedFlags.FFlagPioneerHideOtherGameInvites
local u157 = SharedFlags.FFlagPioneerHideOnlinePresenceToast and FFlagPioneerHideOtherGameInvites

local function getPioneerInviteFilter() -- Line: 77; upvalues: Parent (val)
    return require(Parent.PioneerInviteFilter)
end

local function findShareLink(a1) -- Line: 82; upvalues: type_2 (val)
    local content = a1.content
    local states = content.states and content.states[content.currentState]

    if not states then
        return nil
    end

    for i, v in ipairs(states.visualItems) do
        for k, i2 in pairs(v) do
            if type(i2) == "table" and i2.actions then
                for i3, j in ipairs(i2.actions) do
                    if j.actionType == type_2.ActionTypeEnum.Deeplink
                        and j.path
                        and string.find(j.path, "navigation/share_links", 1, true) then
                        return j.path
                    end
                end
            end
        end
    end

    return nil
end

local u167 = game:DefineFastFlag("EnableDisplayLoggingForToastsFix", false)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local FFlagFriendshipNotifsUseSendrExperiment = SharedFlags.FFlagFriendshipNotifsUseSendrExperiment
local u178 = game:DefineFastString("FriendshipNotifsUseSendrLayerName", "Notification.Toast")
local u184 = game:DefineFastString("FRRToastPositionVariantKey", "frrToastPositionVariant")
local u185 = false
local u186 = nil
local u187 = nil

local function getFRRToastPositionVariant()
    -- Line: 119
    -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (val), u185 (ref), u186 (ref), u187 (ref)
    -- upvalues: IXPServiceWrapper (val), u178 (val), u184 (val)
    if FFlagFriendshipNotifsUseSendrExperiment and not u185 then
        local success, err = pcall(function()
            -- Line: 121
            -- upvalues: u185 (upval), IXPServiceWrapper (upval), u178 (upval)
            u185 = true
            return IXPServiceWrapper:GetLayerData(u178)
        end)
        u186 = success
        u187 = err
    end

    if u186 and u187 then
        return u187[u184]
    end

    return nil
end

local u189 = {frequency = 4, damping = 1}
local getDeviceOrientation = toastNotificationHelper.getDeviceOrientation
local getNotificationSize = toastNotificationHelper.getNotificationSize
local marshalNotificationData = toastNotificationHelper.marshalNotificationData
local calculateToastPosition = toastNotificationHelper.calculateToastPosition
local isToastToRight = toastNotificationHelper.isToastToRight
local calculateTimeRemaining = toastNotificationHelper.calculateTimeRemaining

return function(a1)
    -- Line: 152
    -- upvalues: type_2 (val), toastNotificationHelper (val), constants (val), ToastNotificationProtocol (val)
    -- upvalues: React (val), UserGameSettings (val), getNotificationSize (val), getDeviceOrientation (val)
    -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (val), calculateToastPosition (val), isToastToRight (val)
    -- upvalues: FFlagPioneerHideOtherGameInvites (val), useIsSpatial (val), usePreferredInput (val), Responsive (val)
    -- upvalues: UserInputService (val), useKeyCodeHold (val), useStyle (val), Players (val), Logger (val)
    -- upvalues: analyticsService (val), toastNotificationSessionizationHelper (val), Cryo (val), default (val)
    -- upvalues: u185 (ref), u186 (ref), u187 (ref), IXPServiceWrapper (val), u178 (val), u184 (val), u145 (val)
    -- upvalues: GuiService (val), FFlagNotificationDeeplinkTapListenersEnabled (val), DeeplinkTapListeners (val)
    -- upvalues: JoinExperience (val), HttpService (val), calculateTimeRemaining (val), LifecycleEvents (val)
    -- upvalues: GetFStringPCGDKFilteredNotificationTypes (val), ThirdPartyUserService (val), u167 (val)
    -- upvalues: marshalNotificationData (val), isTenFootInterface (val)
    -- upvalues: GetFFlagFilterSecurityAlertsVRToastEnabled (val), GetFFlagEnableChatNewMessage (val), u157 (val)
    -- upvalues: Parent (val), findShareLink (val), u189 (val), ReactOtter (val), IsVRAppBuild (val), TouchEnabled (val)
    -- upvalues: ImageSetLabel (val), u137 (val), SpringAnimatedItem (val), SwipeDetectionWrapper (val)
    -- upvalues: ClientNotificationWrapper (val), NotificationCardProvider (val), NotificationCard (val)
    -- upvalues: ToastVRWrapper (val), ToastNotificationSnoozeMenu (val), DeeplinkConfirmationModal (val)
    -- types: a1: table
    local UserId, u338, v1
    local u6 = a1.renderLocation == type_2.RenderLocationEnum.CoreScript
    local u9 = toastNotificationHelper.isDesktopDevice()
    local Experience = if not u6 then
        constants.CardTopMargin.App
    else
        constants.CardTopMargin.Experience
    local default_2 = ToastNotificationProtocol.default

    local function v2() -- Line: 159
        return workspace.CurrentCamera.ViewportSize
    end

    local function v3(a1) -- Line: 164; upvalues: constants (upval); types: a1: boolean
        return a1
            and workspace.CurrentCamera.ViewportSize.X < constants.CompactCardThreashold
    end

    local u25, u26 = React.useState(UserGameSettings.ReducedMotion)
    local u37, u38 = React.useState(getNotificationSize(u6, workspace.CurrentCamera.ViewportSize.X))
    local u46, u47 = React.useState(getDeviceOrientation(workspace.CurrentCamera.ViewportSize))
    local u57, u58 = React.useState(if not FFlagFriendshipNotifsUseSendrExperiment then nil else workspace.CurrentCamera.ViewportSize)
    local u62, u63 = React.useState(false)
    local u67, u68 = React.useState(nil)
    local u72, u73 = React.useState(nil)
    local u88, u89 = React.useState(calculateToastPosition(false, isToastToRight(u46), Experience, u25))
    local u93, u94 = React.useState(nil)
    local u98, u99 = React.useState(nil)
    local u104, u105 = React.useState(function() -- Line: 185; upvalues: u6 (val), constants (upval)
        return u6
            and workspace.CurrentCamera.ViewportSize.X < constants.CompactCardThreashold
    end)
    local u109, u110 = React.useState(false)
    local v4, u115 = React.useState(false)
    local u119, u120 = React.useState(false)
    local u124 = React.useRef(false)
    local u130 = if not FFlagPioneerHideOtherGameInvites then nil else React.useRef({})
    local u136 = if not FFlagPioneerHideOtherGameInvites then nil else React.useRef({})
    local u142 = if not FFlagPioneerHideOtherGameInvites then nil else React.useRef(nil)
    local u146, u147 = React.useState(false)
    local u151, u152 = React.useState(false)
    local u156, u157_2 = React.useState(false)
    local u161, u162 = React.useState({})
    local u164 = useIsSpatial()
    local u173 = usePreferredInput() == Responsive.Input.Directional
    local v5, v6 = React.useState(false)
    local u179 = v5
    local u180 = v6
    local v7 = {u173, u179, u67}
    v5 = React.useMemo(
        function() -- Line: 217; upvalues: u173 (val), u179 (ref), u67 (val)
            return not u173 or u179 or u67 == nil
        end,
        v7
    )
    local v8 = {u179}

    React.useEffect(
        function() -- Line: 222; upvalues: u179 (ref), UserInputService (upval), u180 (ref)
            if not u179 then
                return
            end

            local u6 = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 227; upvalues: u180 (upval)
                if a2 then
                    return
                end

                if a1.KeyCode == Enum.KeyCode.ButtonB then
                    u180(false)
                end
            end)

            return function() -- Line: 237; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v8
    )

    v6 = React.useCallback(
        function() -- Line: 243; upvalues: u180 (ref)
            u180(true)
        end,
        {}
    )
    v7 = useKeyCodeHold(Enum.KeyCode.ButtonSelect, constants.SIGNAL_HOLD_INTENT_SECONDS, constants.SIGNAL_HOLD_COMPLETE_SECONDS, v6, v5)
    local holdProgress = v7.holdProgress
    local holding = v7.holding
    local u221, u222 = React.useState((Instance.new("BindableEvent")))
    local v9 = useStyle()

    local function v10()
        -- Line: 260
        -- upvalues: getDeviceOrientation (upval), getNotificationSize (upval), u6 (val), u38 (val), u105 (val)
        -- upvalues: constants (upval), u47 (val)
        local ViewportSize = workspace.CurrentCamera.ViewportSize
        local v1 = getDeviceOrientation(ViewportSize)

        u38((getNotificationSize(u6, ViewportSize.X)))
        u105(u6 and workspace.CurrentCamera.ViewportSize.X < constants.CompactCardThreashold)
        u47(v1)
    end

    local function v11(a1) -- Line: 269; upvalues: default_2 (val); types: a1: string
        default_2:dismissNotification(a1)
    end

    local u252 = u146 or u151

    if not Players or not Players.LocalPlayer then
        UserId = nil
    else
        UserId = Players.LocalPlayer.UserId

        if not UserId then
            UserId = nil
        end
    end

    local function u260(a1, a2, a3)
        -- Line: 276
        -- upvalues: Logger (upval), analyticsService (upval), toastNotificationSessionizationHelper (upval)
        -- upvalues: toastNotificationHelper (upval), Cryo (upval), constants (upval), u6 (val), default (upval)
        -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (upval), type_2 (upval), u185 (upval), u186 (upval)
        -- upvalues: u187 (upval), IXPServiceWrapper (upval), u178 (upval), u184 (upval)
        -- types: a1: string
        local v1

        if a3 == nil then
            return
        end

        Logger:info("NotificationType: {} with event: {}", a3.notificationType, a1)

        local EventStream = analyticsService.EventStream
        toastNotificationSessionizationHelper(a1)

        local v2 = 0

        if a3 and a3.displayTimestamp then
            v2 = DateTime.now().UnixTimestampMillis - a3.displayTimestamp
        end

        local fireEvent = toastNotificationHelper.fireEvent
        local join = Cryo.Dictionary.join
        local v3 = {action_type = a1, delivery_channel = constants.DeliveryChannel}
        v3.notification_type = a3 and a3.notificationType or nil
        v3.notification_id = a3 and a3.id or nil
        v3.recipient_userid = a2 or nil
        v3.recipient_universe_id = if not u6 then nil else game and game.GameId
        local Experience = if not u6 then
            constants.Destinations.App
        else
            constants.Destinations.Experience
        v3.client_destination = Experience
        v3.deliver_timestamp = a3 and a3.deliverTimestamp or nil
        v3.snoozed = if not a3 or not a3.notificationType then
            false
        else
            default:isSnoozedNotificationType(a3.notificationType)
        v3.time_to_action_timestamp = v2

        if not FFlagFriendshipNotifsUseSendrExperiment
            or a3.notificationType ~= type_2.NotificationTypeEnum.FriendRequestReceived then
            v1 = nil
        else
            if FFlagFriendshipNotifsUseSendrExperiment and not u185 then
                local success, err = pcall(function()
                    -- Line: 121
                    -- upvalues: u185 (upval), IXPServiceWrapper (upval), u178 (upval)
                    u185 = true
                    return IXPServiceWrapper:GetLayerData(u178)
                end)
                u186 = success
                u187 = err
            end

            v1 = if not u186 then nil else if not u187 then nil else u187[u184]
        end

        v3.frr_toast_position_variant = v1
        fireEvent(
            EventStream,
            join(
                v3,
                a3 and a3.clientEventsPayload or {}
            )
        )
    end

    local v12 = {u26, UserGameSettings}

    React.useEffect(
        function() -- Line: 323; upvalues: UserGameSettings (upval), u26 (val)
            local u5 = UserGameSettings.Changed:Connect(function(a1)
                -- Line: 324
                -- upvalues: UserGameSettings (upval), u26 (upval)
                if a1 == "ReducedMotion" then
                    local success, err = pcall(function() -- Line: 326; upvalues: UserGameSettings (upval), a1 (val)
                        return UserGameSettings[a1]
                    end)

                    if success then
                        u26(err)
                    end
                end
            end)
            return function() -- Line: 336; upvalues: u5 (val)
                if u5 then
                    u5:Disconnect()
                end
            end
        end,
        v12
    )

    local function v13(a1)
        -- Line: 343
        -- upvalues: u260 (val), type_2 (upval), UserId (val), u67 (val), u115 (val), u221 (val)
        -- types: a1: boolean
        if not a1 then
            u260(type_2.ToastNotificationActionsEnum.ModalCancel, UserId, u67)
            u115(false)
        end

        if u221 then
            u260(type_2.ToastNotificationActionsEnum.ModalConfirm, UserId, u67)
            u221:Fire(a1)
        end
    end

    local v14 = {u93}
    local u306 = React.useCallback(
        function() -- Line: 354; upvalues: u93 (val), u94 (val)
            if u93 then
                task.cancel(u93)
            end

            u94(nil)
        end,
        v14
    )

    function v12(a1) -- Line: 363; upvalues: default_2 (val), u73 (val), u306 (val); types: a1: string
        default_2:dismissNotification(a1)
        u73(nil)
        u306()
    end

    function v14(a1) -- Line: 369; upvalues: constants (upval)
        local state = a1.state and a1.state.timeOnScreenMs

        if state then
            state = state / 1000
        end

        return (state or constants.DefaultNotificationDisplayTime) + 1
    end

    if not u145 then
        v1 = {u119}
        u338 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 407
                -- upvalues: u306 (val), u119 (val), u260 (val), type_2 (upval), UserId (val), GuiService (upval)
                -- upvalues: default_2 (val), u73 (val), u94 (val)
                -- types: a1: string, a2: number
                u306()

                u94(
                    (task.delay(
                        a2,
                        function()
                            -- Line: 409
                            -- upvalues: u119 (upval), u260 (upval), type_2 (upval), UserId (upval), a3 (val)
                            -- upvalues: GuiService (upval), a1 (val), default_2 (upval), u73 (upval), u306 (upval)
                            if not u119 then
                                u260(type_2.ToastNotificationActionsEnum.Ignored, UserId, a3)

                                if a3 and a3.luaNotifInfo then
                                    GuiService:DismissNotification(a1)
                                    return
                                end

                                default_2:dismissNotification(a1)
                                u73(nil)
                                u306()
                            end
                        end
                    ))
                )
            end,
            v1
        )
    else
        function u338(a1, a2, a3)
            -- Line: 381
            -- upvalues: u306 (val), u124 (val), u260 (val), type_2 (upval), UserId (val), GuiService (upval)
            -- upvalues: default_2 (val), u73 (val), u94 (val)
            -- types: a1: string, a2: number
            u306()

            u94(
                (task.delay(
                    a2,
                    function()
                        -- Line: 387
                        -- upvalues: u124 (upval), u306 (upval), u260 (upval), type_2 (upval), UserId (upval), a3 (val)
                        -- upvalues: GuiService (upval), a1 (val), default_2 (upval), u73 (upval)
                        if u124.current then
                            u306()
                            return
                        end

                        u260(type_2.ToastNotificationActionsEnum.Ignored, UserId, a3)

                        if a3 and a3.luaNotifInfo then
                            GuiService:DismissNotification(a1)
                            return
                        end

                        default_2:dismissNotification(a1)
                        u73(nil)
                        u306()
                    end
                ))
            )
        end
    end

    v1 = {u67, u72}
    local u356 = React.useCallback(
        function()
            -- Line: 426
            -- upvalues: u67 (val), u72 (val), GuiService (upval), default_2 (val), u73 (val), u306 (val)
            if u67 and u72 and u72.id == u67.id then
                if u67.luaNotifInfo then
                    GuiService:DismissNotification(u67.id)
                    return
                end

                default_2:dismissNotification(u67.id)
                u73(nil)
                u306()
            end
        end,
        v1
    )

    local function v15()
        -- Line: 443
        -- upvalues: u260 (val), type_2 (upval), UserId (val), u67 (val), u356 (val), u152 (val)
        u260(type_2.ToastNotificationActionsEnum.Dismissed, UserId, u67)
        u356()
        u152(false)
    end

    local v16 = {u6, u221}
    local u373 = React.useCallback(
        function() -- Line: 450; upvalues: u6 (val), u221 (val), u115 (val)
            if u6 and u221 then
                u115(true)
                return u221.Event:Wait()
            end

            return true
        end,
        v16
    )

    local function u374() -- Line: 464; upvalues: u67 (val), u72 (val), u93 (val), u338 (ref), constants (upval)
        if u67 and u72 and not u93 then
            local v1 = u338
            local id = u67.id
            local state = u67.state and u67.state.timeOnScreenMs

            if state then
                state = state / 1000
            end

            v1(id, (state or constants.DefaultNotificationDisplayTime) + 1, u67)
        end
    end

    local u380 = if not u145 then
        function(a1, a2, a3) -- Line: 487; types: a1: boolean, a2: function, a3: function
            if a1 then
                a2()
                return
            end

            a3()
        end
    else
        function(a1, ...)
            -- Line: 478
            -- upvalues: u306 (val), u67 (val), u72 (val), u93 (val), u338 (ref), constants (upval)
            -- types: a1: boolean
            if a1 then
                u306()
                return
            end

            if u67 and u72 and not u93 then
                local v1 = u338
                local id = u67.id
                local state = u67.state and u67.state.timeOnScreenMs

                if state then
                    state = state / 1000
                end

                v1(id, (state or constants.DefaultNotificationDisplayTime) + 1, u67)
            end
        end
    local v17 = {u161}
    local u391 = React.useCallback(
        function() -- Line: 497; upvalues: u161 (val)
            for i, v in ipairs(u161) do
                task.cancel(v)
            end
        end,
        v17
    )
    local v18 = {u391}

    React.useEffect(
        function() -- Line: 503; upvalues: u391 (val)
            return function() -- Line: 506; upvalues: u391 (upval)
                u391()
            end
        end,
        v18
    )

    v18 = {u356, u373}
    local u411 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 512
            -- upvalues: type_2 (upval), u356 (val), u373 (val), FFlagNotificationDeeplinkTapListenersEnabled (upval)
            -- upvalues: DeeplinkTapListeners (upval), u6 (val), JoinExperience (upval), u115 (val), default_2 (val)
            -- upvalues: u260 (val), UserId (val), HttpService (upval), Logger (upval)
            -- upvalues: ToastNotificationProtocol (upval)
            -- types: a3: boolean?
            if a1.actionType == type_2.ActionTypeEnum.Dismiss then
                u356()
                return
            end

            if a1.actionType == type_2.ActionTypeEnum.Deeplink then
                if u373() then
                    if FFlagNotificationDeeplinkTapListenersEnabled and a3 then
                        DeeplinkTapListeners.notify({
                            source = "toast",
                            notificationType = a2 and a2.notificationType,
                            notificationId = a2 and a2.id,
                            url = a1.path or "",
                            isInExperience = u6,
                        })
                    end

                    if not JoinExperience(a1.path or "", u6) then
                        u260(type_2.ToastNotificationActionsEnum.DeeplinkFailed, UserId, a2)
                        u356()

                        return
                    else
                        u115(false)

                        if a2 then
                            default_2:dismissNotification(a2.id)
                            return
                        end
                    end
                end

                return
            end

            if a1.actionType == type_2.ActionTypeEnum.VoltronBroadcast then
                local success, err = pcall(function() -- Line: 549; upvalues: HttpService (upval), a1 (val)
                    return HttpService:JSONDecode(a1.parameters)
                end)

                if success then
                    default_2:voltronBroadcast(a1.messageId, err)
                    return
                end

                Logger:warning("Invalid decoded payload for voltronBroadcast")

                return
            end

            if a1.actionType == type_2.ActionTypeEnum.UpdateState
                and a1.nextState ~= nil
                and a1.nextState ~= ""
                and a2
                and a2.id then
                ToastNotificationProtocol:updateNotification(a2.id, a1.nextState)
            end
        end,
        v18
    )
    local v19 = {u411, u391, calculateTimeRemaining}
    local u424 = React.useCallback(
        function(a1) -- Line: 578; upvalues: u411 (val), u391 (val), calculateTimeRemaining (upval), u162 (val)
            local function executeAllActions(a1_2)
                -- Line: 579
                -- upvalues: u411 (upval), a1 (val)
                -- types: a1_2: table
                for i, v in ipairs(a1_2) do
                    u411(v, a1)
                end
            end

            u391()

            if a1.timers then
                local v1
                local v2 = {}

                for k, v in pairs(a1.timers) do
                    v1 = calculateTimeRemaining(v, a1.notificationReceivedTimestampMs, a1.displayTimestamp)

                    if not (v1 > 0) then
                        for i, i2 in ipairs(v.actions) do
                            u411(i2, a1)
                        end
                    else
                        table.insert(
                            v2,
                            (task.delay(
                                v1 / 1000,
                                function() -- Line: 595; upvalues: v (val), u411 (upval), a1 (val)
                                    for i, i2 in ipairs(v.actions) do
                                        u411(i2, a1)
                                    end
                                end
                            ))
                        )
                    end
                end

                if #v2 > 0 then
                    u162(v2)
                end
            end
        end,
        v19
    )
    local v20 = {u67, u356, u109, u373}
    local u450 = React.useCallback(
        function(a1)
            -- Line: 611
            -- upvalues: u109 (val), u110 (val), u260 (val), UserId (val), u67 (val), LifecycleEvents (upval)
            -- upvalues: u411 (val), FFlagNotificationDeeplinkTapListenersEnabled (upval), type_2 (upval), u373 (val)
            if u109 then
                return
            end

            u110(true)

            if a1.eventName then
                u260(a1.eventName, UserId, u67)
            end

            if a1.actionEventParams and u67 then
                LifecycleEvents:DispatchEvent(
                    LifecycleEvents.ToastEvents.UserAction,
                    u67.notificationType,
                    {
                        userActionType = "click",
                        notificationData = u67,
                        visualItem = a1,
                        parameters = a1.actionEventParams,
                    }
                )
            end

            if a1.actions and #a1.actions > 0 then
                for i, v in ipairs(a1.actions) do
                    u411(v, u67, if not FFlagNotificationDeeplinkTapListenersEnabled then nil else true)

                    if v.actionType == type_2.ActionTypeEnum.Deeplink and u373() then
                        break
                    end
                end
            end

            u110(false)
        end,
        v20
    )

    local function u451(a1, a2)
        -- Line: 657
        -- upvalues: GetFStringPCGDKFilteredNotificationTypes (upval), ThirdPartyUserService (upval), default_2 (val)
        -- upvalues: type_2 (upval), u167 (upval), default (upval), u260 (val), UserId (val), u68 (val)
        -- upvalues: constants (upval), u338 (ref), u424 (val), GuiService (upval), u99 (val)
        local state, v1
        a1.displayTimestamp = DateTime.now().UnixTimestampMillis

        if GetFStringPCGDKFilteredNotificationTypes()[a1.notificationType]
            and ThirdPartyUserService
            and ThirdPartyUserService:IsChatRestrictionSupported()
            and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                ~= Enum.ChatRestrictionStatus.NotRestricted then
            default_2:dismissNotification(a1.id)
            return
        end

        local Update = if a2 ~= "update" then
            type_2.ToastNotificationActionsEnum.Display
        else
            type_2.ToastNotificationActionsEnum.Update

        if u167 then
            if default:isSnoozedNotificationType(a1.notificationType) then
                default_2:dismissNotification(a1.id)
                return
            end

            u260(Update, UserId, a1)
            u68(a1)

            state = a1.state and a1.state.timeOnScreenMs

            if state then
                state = state / 1000
            end

            v1 = (state or constants.DefaultNotificationDisplayTime) + 1
            u338(a1.id, v1, a1)

            if a2 == "display" then
                u424(a1)
            end

            if a1 and a1.luaNotifInfo then
                GuiService:OnNotificationDisplayed(a1.id)
            end

            u99(nil)

            return
        end

        u260(Update, UserId, a1)

        if default:isSnoozedNotificationType(a1.notificationType) then
            default_2:dismissNotification(a1.id)
            return
        end

        u68(a1)

        state = a1.state and a1.state.timeOnScreenMs

        if state then
            state = state / 1000
        end

        v1 = (state or constants.DefaultNotificationDisplayTime) + 1
        u338(a1.id, v1, a1)

        if a2 == "display" then
            u424(a1)
        end

        if a1 and a1.luaNotifInfo then
            GuiService:OnNotificationDisplayed(a1.id)
        end

        u99(nil)
    end

    function v20(a1, a2)
        -- Line: 704
        -- upvalues: u98 (val), u451 (val), LifecycleEvents (upval), u99 (val)
        -- types: a2: number
        if u98 then
            task.cancel(u98)
        end

        u99(
            (task.delay(
                a2,
                function() -- Line: 708; upvalues: u451 (upval), a1 (val), LifecycleEvents (upval)
                    u451(a1, "display")
                    LifecycleEvents:DispatchEvent(LifecycleEvents.ToastEvents.Display, a1.notificationType, a1)
                end
            ))
        )
    end

    local function u478(a1)
        -- Line: 715
        -- upvalues: marshalNotificationData (upval), u73 (val), LifecycleEvents (upval)
        if a1 and a1.content and a1.content.id ~= nil then
            local v1 = marshalNotificationData(a1)
            u73(v1)
            LifecycleEvents:DispatchEvent(LifecycleEvents.ToastEvents.AttemptDisplay, v1.notificationType, v1)

            return
        end

        u73(nil)
    end

    local u510 = React.useCallback(
        function(a1)
            -- Line: 729
            -- upvalues: isTenFootInterface (upval), type_2 (upval), GetFFlagFilterSecurityAlertsVRToastEnabled (upval)
            -- upvalues: u164 (val), GetFFlagEnableChatNewMessage (upval), default_2 (val), u157 (upval), Parent (upval)
            -- upvalues: FFlagPioneerHideOtherGameInvites (upval), u142 (val), u130 (val), u136 (val)
            -- upvalues: findShareLink (upval), u478 (val), marshalNotificationData (upval), u73 (val)
            -- upvalues: LifecycleEvents (upval)
            if isTenFootInterface()
                and a1
                and a1.notificationType ~= nil
                and a1.notificationType ~= type_2.NotificationTypeEnum.ClientNotification then
                return
            end

            if GetFFlagFilterSecurityAlertsVRToastEnabled()
                and u164
                and a1
                and a1.notificationType ~= nil
                and a1.notificationType == type_2.NotificationTypeEnum.SecurityAlert then
                return
            end

            if a1
                and a1.notificationType == type_2.NotificationTypeEnum.ChatNewMessage
                and not GetFFlagEnableChatNewMessage()
                and a1.content
                and a1.content.id then
                local id_2 = a1.content.id
                default_2:dismissNotification(id_2)

                return
            end

            if u157 and a1 and a1.content and a1.content.id ~= nil then
                local notificationType_2 = a1.notificationType or a1.content.notificationType

                if notificationType_2 == type_2.NotificationTypeEnum.PresenceOnlineToast
                    and require(Parent.PioneerInviteFilter).isActive() then
                    local id_3 = a1.content.id
                    default_2:dismissNotification(id_3)

                    return
                end
            end

            if not FFlagPioneerHideOtherGameInvites then
                if a1 and a1.content and a1.content.id ~= nil then
                    local v1 = marshalNotificationData(a1)
                    u73(v1)
                    LifecycleEvents:DispatchEvent(LifecycleEvents.ToastEvents.AttemptDisplay, v1.notificationType, v1)

                    return
                end

                u73(nil)

                return
            end

            u142.current = a1

            if a1
                and a1.notificationType == type_2.NotificationTypeEnum.ExperienceInvitation
                and a1.content
                and a1.content.id ~= nil
                and not u130.current[a1.content.id]
                and require(Parent.PioneerInviteFilter).isActive() then
                local id = a1.content.id

                if u136.current[id] then
                    return
                end

                u136.current[id] = true
                local u91 = findShareLink(a1)

                task.spawn(function()
                    -- Line: 798
                    -- upvalues: u91 (val), Parent (upval), u136 (upval), id (val), default_2 (upval), u142 (upval)
                    -- upvalues: u130 (upval), u478 (upval)
                    local v1 = u91
                        and require(Parent.PioneerInviteFilter).isShareLinkForCurrentGame(u91)
                    u136.current[id] = nil

                    if not v1 then
                        default_2:dismissNotification(id)
                        return
                    end

                    local current = u142.current

                    if current and current.content and current.content.id == id then
                        u130.current[id] = true
                        u478(current)
                    end
                end)

                return
            end

            u478(a1)
        end,
        {}
    )

    if FFlagPioneerHideOtherGameInvites then
        React.useEffect(
            function() -- Line: 832; upvalues: u142 (val)
                return function() -- Line: 833; upvalues: u142 (upval)
                    u142.current = nil
                end
            end,
            {}
        )
    end

    local v21 = {u72}
    React.useEffect(
        function()
            -- Line: 840
            -- upvalues: u72 (val), u67 (val), u451 (val), LifecycleEvents (upval), constants (upval), u189 (upval)
            -- upvalues: u98 (val), u99 (val)
            if u72 then
                if u67 and u67.id == u72.id then
                    u451(u72, "update")
                    LifecycleEvents:DispatchEvent(LifecycleEvents.ToastEvents.Update, u72.notificationType, u72)

                    return
                end

                local DisplayNotificationDelay = constants.DisplayNotificationDelay

                if u72.luaNotifInfo ~= nil then
                    DisplayNotificationDelay = if not u67 then 0 else 1 / u189.frequency
                end

                local u29 = u72

                if u98 then
                    task.cancel(u98)
                end

                u99(
                    (task.delay(
                        DisplayNotificationDelay,
                        function() -- Line: 708; upvalues: u451 (upval), u29 (val), LifecycleEvents (upval)
                            u451(u29, "display")
                            LifecycleEvents:DispatchEvent(LifecycleEvents.ToastEvents.Display, u29.notificationType, u29)
                        end
                    ))
                )
            end
        end,
        v21
    )

    v21 = {u72, u67}
    React.useEffect(
        function() -- Line: 871; upvalues: u72 (val), u67 (val), u63 (val), u180 (ref)
            local v1

            if not u72 or not u67 then
                v1 = false
            else
                v1 = true

                if u72.id ~= u67.id then
                    v1 = false
                end
            end

            u63(v1)

            if not v1 then
                u180(false)
            end
        end,
        v21
    )

    v21 = {u62, u109, u146, u151, u156, u179, holding}
    React.useEffect(
        function()
            -- Line: 888
            -- upvalues: u62 (val), u109 (val), u146 (val), u151 (val), u156 (val), u179 (ref), holding (val)
            -- upvalues: u120 (val), u145 (upval), u124 (val)
            local v1 = u62 and (u109 or u146 or u151 or u156 or u179 or holding)
            u120(v1)

            if u145 then
                u124.current = v1
            end
        end,
        v21
    )

    v21 = {u119}
    React.useEffect(
        function() -- Line: 917; upvalues: u145 (upval), u380 (ref), u119 (val), u306 (val), u374 (val)
            if u145 then
                u380(u119)
                return
            end

            u380(u119, u306, u374)
        end,
        v21
    )

    local u631, u632 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 926; upvalues: u62 (val), u68 (val), u391 (val)
            if not u62 then
                u68(nil)
                u391()
            end
        end
    )
    local v22 = {u62, u632}

    React.useEffect(
        function() -- Line: 933; upvalues: u632 (val), ReactOtter (upval), u62 (val), u189 (upval)
            local v1 = if not u62 then 1 else 0
            u632(ReactOtter.spring(v1, u189))
        end,
        v22
    )

    v22 = {
        u46,
        u62,
        u25,
        if not FFlagFriendshipNotifsUseSendrExperiment then nil else u67,
        if not FFlagFriendshipNotifsUseSendrExperiment then nil else Experience,
        if not FFlagFriendshipNotifsUseSendrExperiment then nil else u57,
    }
    React.useEffect(
        function()
            -- Line: 939
            -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (upval), u67 (val), type_2 (upval), u185 (upval)
            -- upvalues: u186 (upval), u187 (upval), IXPServiceWrapper (upval), u178 (upval), u184 (upval)
            -- upvalues: calculateToastPosition (upval), u62 (val), isToastToRight (upval), u46 (val), Experience (val)
            -- upvalues: u25 (val), u57 (val), u89 (val)
            local v1

            if not FFlagFriendshipNotifsUseSendrExperiment then
                v1 = calculateToastPosition(u62, isToastToRight(u46), Experience, u25)
            else
                local v2

                if not u67
                    or u67.notificationType ~= type_2.NotificationTypeEnum.FriendRequestReceived then
                    v2 = nil
                else
                    if FFlagFriendshipNotifsUseSendrExperiment and not u185 then
                        local success, err = pcall(function()
                            -- Line: 121
                            -- upvalues: u185 (upval), IXPServiceWrapper (upval), u178 (upval)
                            u185 = true
                            return IXPServiceWrapper:GetLayerData(u178)
                        end)
                        u186 = success
                        u187 = err
                    end

                    v2 = if (if not u186 then nil else if not u187 then nil else u187[u184])
                        ~= "legacyBottomRight" then
                        nil
                    else
                        "legacyBottomRight"
                end

                v1 = calculateToastPosition(u62, isToastToRight(u46), Experience, u25, v2, u57)
            end

            u89(v1)
        end,
        v22
    )

    React.useEffect(
        function()
            -- Line: 976
            -- upvalues: getDeviceOrientation (upval), getNotificationSize (upval), u6 (val), u38 (val), u105 (val)
            -- upvalues: constants (upval), u47 (val), FFlagFriendshipNotifsUseSendrExperiment (upval), u58 (val)
            local ViewportSize = workspace.CurrentCamera.ViewportSize
            local v1 = getDeviceOrientation(ViewportSize)
            local v2 = getNotificationSize(u6, ViewportSize.X)

            u38(v2)
            u105(u6 and workspace.CurrentCamera.ViewportSize.X < constants.CompactCardThreashold)
            u47(v1)

            local u40 = (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 980
                -- upvalues: getDeviceOrientation (upval), getNotificationSize (upval), u6 (upval), u38 (upval)
                -- upvalues: u105 (upval), constants (upval), u47 (upval)
                -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (upval), u58 (upval)
                local ViewportSize = workspace.CurrentCamera.ViewportSize
                local v1 = getDeviceOrientation(ViewportSize)
                local v2 = getNotificationSize(u6, ViewportSize.X)

                u38(v2)
                u105(u6 and workspace.CurrentCamera.ViewportSize.X < constants.CompactCardThreashold)
                u47(v1)

                if FFlagFriendshipNotifsUseSendrExperiment then
                    u58(workspace.CurrentCamera.ViewportSize)
                end
            end)

            return function() -- Line: 987; upvalues: u40 (val)
                if u40 then
                    u40:Disconnect()
                end
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 995; upvalues: u98 (val), u93 (val), u221 (val), u222 (val)
            return function() -- Line: 996; upvalues: u98 (upval), u93 (upval), u221 (upval), u222 (upval)
                if u98 then
                    task.cancel(u98)
                end

                if u93 then
                    task.cancel(u93)
                end

                if u221 then
                    u222(nil)
                    u221:Fire(false)
                    u221:Destroy()
                end
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 1012; upvalues: u6 (val), type_2 (upval), u9 (val), default_2 (val)
            task.delay(
                0,
                function() -- Line: 1013; upvalues: u6 (upval), type_2 (upval), u9 (upval), default_2 (upval)
                    local v1 = if not u6 then
                        {
                            type_2.ChannelListEnum.App,
                            type_2.ChannelListEnum.Dual,
                        }
                    else
                        {
                            type_2.ChannelListEnum.Experience,
                            type_2.ChannelListEnum.Dual,
                        }

                    if u9 then
                        table.insert(v1, type_2.ChannelListEnum.Desktop)
                    end

                    default_2:setupNotifications(v1)
                end
            )
        end,
        {}
    )

    v22 = {u510}
    React.useEffect(
        function() -- Line: 1033; upvalues: default_2 (val), u510 (val)
            local u4 = default_2:listenToDisplayNotification(u510)
            return function() -- Line: 1035; upvalues: u4 (val)
                if u4 then
                    u4:Disconnect()
                end
            end
        end,
        v22
    )

    local u834 = IsVRAppBuild()
    local u839 = u62

    if not u839 then
        u839 = not u834
    end

    local u855 = u252

    if u855 then
        u855 = not TouchEnabled

        if u855 then
            u855 = not u834

            if u855 then
                u855 = u62
            end
        end
    end

    local createElement = React.createElement
    local v23 = {
        ZIndex = 2,
        LayoutOrder = 1,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.new(0, constants.CardSizeDefault.closeButton, 0, constants.CardSizeDefault.closeButton),
        Position = UDim2.new(0, -10, 0, -10),
        BackgroundTransparency = v9.Theme.BackgroundUIDefault.Transparency,
        BackgroundColor3 = v9.Theme.BackgroundUIDefault.Color,
        Text = "",
        [React.Event.Activated] = v15,
    }

    v23[React.Event.MouseEnter] = function() -- Line: 1060; upvalues: u152 (val)
        u152(true)
    end

    v23[React.Event.MouseLeave] = function() -- Line: 1063; upvalues: u152 (val)
        u152(false)
    end

    local u970 = createElement(
        "TextButton",
        v23,
        {
            Border = React.createElement(
                "UIStroke",
                {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = v9.Theme.UIDefault.Color,
                }
            ),
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = constants.DefaultCardCloseButtonCornerRadius}
            ),
            CloseButtonIcon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, constants.CardSizeDefault.closeIcon, 0, constants.CardSizeDefault.closeIcon),
                    Image = u137,
                    ImageColor3 = v9.Theme.SystemPrimaryDefault.Color,
                }
            ),
        }
    )
    local v24 = {
        constants,
        v9,
        u67,
        u839,
        u62,
        u104,
        u855,
        u252,
        u88,
        v15,
        u147,
        u152,
        u450,
    }
    local v25 = React.useMemo(
        function()
            -- Line: 1086
            -- upvalues: React (upval), SpringAnimatedItem (upval), u37 (val), u839 (val), u67 (val), u260 (val)
            -- upvalues: type_2 (upval), UserId (val), u147 (val), u88 (val), u189 (upval), u834 (val), u62 (val)
            -- upvalues: u68 (val), u391 (val), SwipeDetectionWrapper (upval), u356 (val), u152 (val)
            -- upvalues: ClientNotificationWrapper (upval), u157_2 (val), u855 (val), u970 (val)
            -- upvalues: NotificationCardProvider (upval), u104 (val), u450 (val), u631 (val), NotificationCard (upval)
            -- upvalues: u252 (val), u179 (ref), u173 (val), holdProgress (val)
            local v1, v2
            local createElement = React.createElement
            local AnimatedFrame = SpringAnimatedItem.AnimatedFrame
            local v3 = {}
            local v4 = {
                ClipsDescendants = false,
                Size = u37,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Active = true,
                Visible = u839 and u67 ~= nil,
            }

            v4[React.Event.MouseEnter] = function()
                -- Line: 1095
                -- upvalues: u260 (upval), type_2 (upval), UserId (upval), u67 (upval), u147 (upval)
                u260(type_2.ToastNotificationActionsEnum.Hover, UserId, u67)
                u147(true)
            end

            v4[React.Event.MouseLeave] = function() -- Line: 1103; upvalues: u147 (upval)
                u147(false)
            end

            v3.regularProps = v4
            v3.animatedValues = u88
            v3.springOptions = u189

            function v3.mapValuesToProps(a1) -- Line: 1109; upvalues: u834 (upval)
                local v1 = {}
                local v2 = if not u834 then
                    UDim2.new(a1.positionX, a1.positionXOffset, a1.positionY, a1.positionYOffset)
                else
                    UDim2.new(0.5, 0, 0.5, 0)
                v1.Position = v2
                v2 = if not u834 then
                    Vector2.new(a1.anchorX, a1.anchorY)
                else
                    Vector2.new(0.5, 0.5)
                v1.AnchorPoint = v2

                return v1
            end

            function v3.onComplete() -- Line: 1124; upvalues: u62 (upval), u68 (upval), u391 (upval)
                if not u62 then
                    u68(nil)
                    u391()
                end
            end

            v4 = {}
            local createElement_2 = React.createElement
            local v5 = {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                swipeEnabled = u62,
                swipeCallback = function(a1)
                    -- Line: 1135
                    -- upvalues: u260 (upval), type_2 (upval), UserId (upval), u67 (upval), u356 (upval), u152 (upval)
                    if a1 == Enum.SwipeDirection.Up or a1 == Enum.SwipeDirection.Right then
                        u260(type_2.ToastNotificationActionsEnum.Dismissed, UserId, u67)
                        u356()
                        u152(false)
                    end
                end,
            }
            local v6 = {}

            if not u67 or not u67.luaNotifInfo or not u67.id then
                local createElement_4 = React.createElement
                v1 = {
                    state = u67 and u67.state,
                    isCompact = u104,
                    handleActions = u450,
                    notificationReceivedTimestampMs = u67 and u67.notificationReceivedTimestampMs,
                    timers = u67 and u67.timers,
                    displayTimestampMs = u67 and u67.displayTimestamp,
                }
                local v7 = {
                    NotificationCardCanvasGroup = if not u67 then
                        nil
                    else
                        React.createElement(
                            "CanvasGroup",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                AutomaticSize = Enum.AutomaticSize.Y,
                                Size = u37,
                                GroupTransparency = u631,
                            },
                            {
                                NotificationCard = React.createElement(
                                    NotificationCard,
                                    {
                                        isHover = u252,
                                        shouldAutoFocus = u179,
                                        showHoldButton = u173,
                                        holdProgress = holdProgress,
                                    }
                                ),
                            }
                        ),
                    ToastCloseButton = if not u855 then nil else u970,
                }
                v2 = createElement_4(NotificationCardProvider, v1, v7)
            else
                local createElement_3 = React.createElement
                v1 = {
                    notificationInfo = u67.luaNotifInfo,
                    notificationId = u67.id,
                    onPause = u157_2,
                    onHover = u147,
                    width = u37.X,
                }
                v2 = createElement_3(
                    ClientNotificationWrapper,
                    v1,
                    {ToastCloseButton = if not u855 then nil else u970}
                )
            end

            v6.NotificationProvider = v2
            v4.SwipeDetector = createElement_2(SwipeDetectionWrapper, v5, v6)

            return createElement(AnimatedFrame, v3, v4)
        end,
        v24
    )

    if u834 then
        return (React.createElement(
            ToastVRWrapper,
            {
                isConfirmModalOpen = v4,
                isToastOpen = u62,
                isCoreScript = u6,
                ToastComponent = v25,
                ToastNotificationSnoozeMenu = React.createElement(ToastNotificationSnoozeMenu),
                ConfirmationModalComponent = React.createElement(
                    DeeplinkConfirmationModal,
                    {backgroundTransparency = 1, closeCallback = v13}
                ),
            }
        ))
    end

    return (React.createElement(
        "ScreenGui",
        {
            IgnoreGuiInset = true,
            DisplayOrder = a1.displayOrder,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            Toast = v25,
            ToastNotificationSnoozeMenu = React.createElement(ToastNotificationSnoozeMenu),
            DeeplinkConfirmationModal = v4 and React.createElement(
                DeeplinkConfirmationModal,
                {closeCallback = v13}
            ),
        }
    ))
end