-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotificationsBellIcon
-- Decompile time: 32.28 ms

local StreamNotifications_2 = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications_2.Parent
local React = require(Parent.React)
local StreamNotifications = require(StreamNotifications_2.StreamNotifications)
local StreamNotificationStore = require(StreamNotifications_2.StreamNotificationStore)
local SharedFlags = require(Parent.SharedFlags)
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local HttpService = game:GetService("HttpService")
local UIBlox = require(Parent.UIBlox)
local Badge = UIBlox.App.Indicator.Badge
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.Constant.IconSize
local Images = UIBlox.App.ImageSet.Images
local BadgeVariant = UIBlox.App.Indicator.Enum.BadgeVariant
local UtilityActionIcon = UIBlox.App.Button.UtilityActionIcon
local Foundation = require(Parent.Foundation)
local Popover = Foundation.Popover
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local useTokens = Foundation.Hooks.useTokens
local EventStream = require(StreamNotifications_2.analytics.analyticsService).EventStream
local NotificationHelper = require(Parent.NotificationsCommon).NotificationHelper
local ixpHelper = require(Parent.NotificationsCommon).ixpHelper
local constants = require(StreamNotifications_2.constants)
local analyticsConstants = require(StreamNotifications_2.analytics.analyticsConstants)
local GetFStringNotificationsStreamNotificationUXLayer = require(Parent.SharedFlags).GetFStringNotificationsStreamNotificationUXLayer
local isAppNavEnabled = require(Parent.SharedFlags).isAppNavEnabled
local useSignalState = require(Parent.SignalsReact).useSignalState
local StreamNotificationDropdownExperimentation = require(StreamNotifications_2.StreamNotificationDropdownExperimentation)
local RoactAppPolicy = (require(Parent.UniversalAppPolicy)).RoactAppPolicy
local GetFFlagNotificationsComplianceShouldRestrictStream = SharedFlags.GetFFlagNotificationsComplianceShouldRestrictStream
local FFlagEnableNotificationsDeeplink = SharedFlags.FFlagEnableNotificationsDeeplink
local FFlagStreamNotificationBellEntryPoint = SharedFlags.FFlagStreamNotificationBellEntryPoint
local FFlagSignalsNavP3bTopBar = SharedFlags.FFlagSignalsNavP3bTopBar
local FFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local FFlagStreamNotificationDropdownSingleOwner = SharedFlags.FFlagStreamNotificationDropdownSingleOwner
local FFlagStreamNotificationDropdownFocusedOwner = SharedFlags.FFlagStreamNotificationDropdownFocusedOwner
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagPauseScrollAwayForNotificationsDropdown = SharedFlags.FFlagPauseScrollAwayForNotificationsDropdown
local VisibilityControl = (require(Parent.AppNavBar)).VisibilityControl
local u112 = Images["icons/common/notificationOff"]

local function GetIsFriendCommunicationRestricted() -- Line: 50; upvalues: ThirdPartyUserService (val)
    return ThirdPartyUserService
        and ThirdPartyUserService:IsChatRestrictionSupported()
            and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                ~= Enum.ChatRestrictionStatus.NotRestricted
end

local function v1(a1)
    -- Line: 75
    -- upvalues: React (val), FFlagStreamNotificationDropdownSingleOwner (val)
    -- upvalues: FFlagStreamNotificationDropdownFocusedOwner (val), HttpService (val), StreamNotificationStore (val)
    -- upvalues: FFlagEnableNotificationsDeeplink (val), useSignalState (val)
    -- upvalues: StreamNotificationDropdownExperimentation (val), useTokens (val)
    -- upvalues: FFlagStreamNotificationBellEntryPoint (val), FFlagSignalsNavP3bTopBar (val), NotificationHelper (val)
    -- upvalues: EventStream (val), analyticsConstants (val), constants (val), StreamNotifications (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), FFlagPauseScrollAwayForNotificationsDropdown (val)
    -- upvalues: GetFFlagNotificationsComplianceShouldRestrictStream (val), isAppNavEnabled (val)
    -- upvalues: VisibilityControl (val), ThirdPartyUserService (val), ixpHelper (val)
    -- upvalues: GetFStringNotificationsStreamNotificationUXLayer (val), FFlagEnableHeaderBarButtonsUpdate (val)
    -- upvalues: Foundation (val), Popover (val), PopoverSide (val), PopoverAlign (val), u112 (val)
    -- upvalues: UtilityActionIcon (val), IconButton (val), IconSize (val), Badge (val), BadgeVariant (val)
    -- types: a1: table
    local u93, v1
    local u4, u5 = React.useState(false)
    local current = nil

    if FFlagStreamNotificationDropdownSingleOwner then
        local v2 = React.useRef(nil)

        if v2.current == nil then
            local PrimaryBellId = if not FFlagStreamNotificationDropdownFocusedOwner then
                if not a1.isPrimary then
                    HttpService:GenerateGUID(false)
                else
                    StreamNotificationStore.PrimaryBellId
            else
                HttpService:GenerateGUID(false)
            v2.current = PrimaryBellId
        end

        current = v2.current
    end

    local u49 = u4
    local u55 = nil
    local u41 = a1.isFocused ~= false
    local u78 = u4

    if FFlagEnableNotificationsDeeplink then
        u49 = useSignalState(StreamNotificationStore.getStreamPresented)

        if not FFlagStreamNotificationDropdownSingleOwner then
            u78 = u49
        else
            u55 = useSignalState(StreamNotificationStore.getActiveBellId)
            u78 = if not FFlagStreamNotificationDropdownFocusedOwner then
                StreamNotificationStore.isBellActive(u49, u55, current, a1.isPrimary)
            else
                StreamNotificationStore.isBellActive(u49, u55, current, a1.isPrimary, u41)
        end
    end

    if FFlagStreamNotificationDropdownFocusedOwner and not u41 then
        u78 = false
    end

    local u84 = StreamNotificationDropdownExperimentation.getDropdownEnabled()
    local v3 = useTokens()

    if not a1.notificationCount then
        u93 = 0
    else
        u93 = tonumber(a1.notificationCount)

        if not u93 then
            u93 = 0
        end
    end

    local layoutOrder = a1.layoutOrder
    local v4 = 44

    if a1.compactWidth then
        v4 = 34
    end

    if FFlagStreamNotificationDropdownFocusedOwner then
        v1 = {u55, current, u41, u49, u4}
        React.useEffect(
            function()
                -- Line: 130
                -- upvalues: u41 (val), FFlagEnableNotificationsDeeplink (upval), u55 (ref), current (ref), u49 (ref)
                -- upvalues: StreamNotificationStore (upval), u4 (val), u5 (val)
                if u41 then
                    return
                end

                if FFlagEnableNotificationsDeeplink and u55 == current then
                    if not u49 then
                        StreamNotificationStore.setActiveBellId(StreamNotificationStore.PrimaryBellId)
                        return
                    end

                    StreamNotificationStore.setActiveBellId(nil)
                    StreamNotificationStore.setStreamPresented(false)

                    return
                end

                if not FFlagEnableNotificationsDeeplink and u4 then
                    u5(false)
                end
            end,
            v1
        )
    end

    local function readEntryPoint()
        -- Line: 150
        -- upvalues: FFlagStreamNotificationBellEntryPoint (upval), FFlagSignalsNavP3bTopBar (upval), a1 (val)
        if not FFlagStreamNotificationBellEntryPoint then
            return nil
        end

        if FFlagSignalsNavP3bTopBar and a1.getEntryPoint then
            return (a1.getEntryPoint())
        end

        return a1.entryPoint
    end

    local v5 = {u93}

    React.useEffect(
        function()
            -- Line: 159
            -- upvalues: u93 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
            -- upvalues: constants (upval), FFlagStreamNotificationBellEntryPoint (upval)
            -- upvalues: FFlagSignalsNavP3bTopBar (upval), a1 (val)
            if u93 > 0 then
                local fireEvent = NotificationHelper.fireEvent
                local seen = analyticsConstants.Context.seen
                local openCTAShown = analyticsConstants.EventNames.openCTAShown
                local v1 = {count = u93, sendrVersion = constants.SENDRVersion}
                v1.entryPoint = if FFlagStreamNotificationBellEntryPoint then
                    if not FFlagSignalsNavP3bTopBar then
                        a1.entryPoint
                    else
                        if not a1.getEntryPoint then a1.entryPoint else a1.getEntryPoint()
                else
                    nil

                fireEvent(EventStream, seen, openCTAShown, v1)
            end
        end,
        v5
    )

    local useMemo = React.useMemo
    v5 = {u78, if not FFlagKeepSideSheetOpenBesideMenu then nil else a1.displayOrder}
    local v6 = useMemo(
        function()
            -- Line: 174
            -- upvalues: u78 (ref), React (upval), StreamNotifications (upval), FFlagEnableNotificationsDeeplink (upval)
            -- upvalues: StreamNotificationStore (upval), u5 (val), FFlagKeepSideSheetOpenBesideMenu (upval), a1 (val)
            if u78 then
                return React.createElement(
                    StreamNotifications,
                    {
                        displayStream = if not FFlagEnableNotificationsDeeplink then
                            u5
                        else
                            StreamNotificationStore.setStreamPresented,
                        displayOrder = if not FFlagKeepSideSheetOpenBesideMenu then nil else a1.displayOrder,
                    }
                )
            end

            return nil
        end,
        v5
    )

    if FFlagPauseScrollAwayForNotificationsDropdown then
        local shouldRestrictStream = GetFFlagNotificationsComplianceShouldRestrictStream()
            and a1.shouldRestrictStream
        local u197 = u78

        if u197 then
            u197 = u84

            if u197 then
                u197 = isAppNavEnabled()

                if u197 then
                    u197 = not shouldRestrictStream
                end
            end
        end

        local v7 = {u197}
        React.useEffect(
            function() -- Line: 194; upvalues: u197 (val), VisibilityControl (upval)
                if u197 then
                    return VisibilityControl.pause()
                end

                return nil
            end,
            v7
        )
    end

    if GetFFlagNotificationsComplianceShouldRestrictStream() and a1.shouldRestrictStream then
        return nil
    end

    v1 = if not ThirdPartyUserService
        or not ThirdPartyUserService:IsChatRestrictionSupported()
            or not (ThirdPartyUserService.FriendCommunicationRestrictionStatus
                ~= Enum.ChatRestrictionStatus.NotRestricted) then
        if not (u93 > 0) then nil else u93
    else
        nil

    local function onBellActivated()
        -- Line: 215
        -- upvalues: StreamNotificationDropdownExperimentation (upval), ixpHelper (upval)
        -- upvalues: GetFStringNotificationsStreamNotificationUXLayer (upval), u84 (val)
        -- upvalues: FFlagEnableNotificationsDeeplink (upval), FFlagStreamNotificationDropdownSingleOwner (upval)
        -- upvalues: StreamNotificationStore (upval), u78 (ref), current (ref), u5 (val), NotificationHelper (upval)
        -- upvalues: EventStream (upval), analyticsConstants (upval), u93 (val), constants (upval)
        -- upvalues: FFlagStreamNotificationBellEntryPoint (upval), FFlagSignalsNavP3bTopBar (upval), a1 (val)
        local v1
        StreamNotificationDropdownExperimentation.logExposure()
        ixpHelper.logUserLayerExposure(GetFStringNotificationsStreamNotificationUXLayer())

        if not u84 then
            if not FFlagEnableNotificationsDeeplink then
                u5(true)
            else
                if FFlagStreamNotificationDropdownSingleOwner then
                    StreamNotificationStore.setActiveBellId(current)
                end

                StreamNotificationStore.setStreamPresented(true)
            end

            local fireEvent_3 = NotificationHelper.fireEvent
            local click_3 = analyticsConstants.Context.click
            local openContent_2 = analyticsConstants.EventNames.openContent
            v1 = {countOfUnreadNotification = u93, sendrVersion = constants.SENDRVersion}
            v1.entryPoint = if FFlagStreamNotificationBellEntryPoint then
                if not FFlagSignalsNavP3bTopBar then
                    a1.entryPoint
                else
                    if not a1.getEntryPoint then a1.entryPoint else a1.getEntryPoint()
            else
                nil

            fireEvent_3(EventStream, click_3, openContent_2, v1)
        else
            if not FFlagEnableNotificationsDeeplink then
                u5(not u78)
            else
                if FFlagStreamNotificationDropdownSingleOwner then
                    local v2 = if not u78 then current else nil
                    StreamNotificationStore.setActiveBellId(v2)
                end

                StreamNotificationStore.setStreamPresented(not u78)
            end

            if not u78 then
                local fireEvent_2 = NotificationHelper.fireEvent
                local click_2 = analyticsConstants.Context.click
                local openContent = analyticsConstants.EventNames.openContent
                v1 = {countOfUnreadNotification = u93, sendrVersion = constants.SENDRVersion}
                v1.entryPoint = if FFlagStreamNotificationBellEntryPoint then
                    if not FFlagSignalsNavP3bTopBar then
                        a1.entryPoint
                    else
                        if not a1.getEntryPoint then a1.entryPoint else a1.getEntryPoint()
                else
                    nil

                fireEvent_2(EventStream, click_2, openContent, v1)
            else
                NotificationHelper.fireEvent(
                    EventStream,
                    analyticsConstants.Context.click,
                    analyticsConstants.EventNames.closeContent,
                    {closeMethod = analyticsConstants.CloseMethod.bellIcon}
                )
            end
        end

        if a1.onActivated then
            a1.onActivated()
        end
    end

    local function onPopoverDismiss()
        -- Line: 283
        -- upvalues: FFlagEnableNotificationsDeeplink (upval), FFlagStreamNotificationDropdownSingleOwner (upval)
        -- upvalues: StreamNotificationStore (upval), u5 (val), NotificationHelper (upval), EventStream (upval)
        -- upvalues: analyticsConstants (upval)
        if not FFlagEnableNotificationsDeeplink then
            u5(false)
        else
            if FFlagStreamNotificationDropdownSingleOwner then
                StreamNotificationStore.setActiveBellId(nil)
            end

            StreamNotificationStore.setStreamPresented(false)
        end

        NotificationHelper.fireEvent(
            EventStream,
            analyticsConstants.Context.click,
            analyticsConstants.EventNames.closeContent,
            {closeMethod = analyticsConstants.CloseMethod.backgroundOverlay}
        )
    end

    if not FFlagEnableHeaderBarButtonsUpdate then
        if isAppNavEnabled() then
            local BellIconOpen = if not u84 then
                u112
            else
                if not u78 then u112 else constants.Dropdown.BellIconOpen

            if u84 then
                return (React.createElement(
                    Popover.Root,
                    {isOpen = u78},
                    {
                        Anchor = React.createElement(
                            Popover.Anchor,
                            nil,
                            {
                                BellIcon = React.createElement(
                                    UtilityActionIcon,
                                    {
                                        icon = BellIconOpen,
                                        onActivated = onBellActivated,
                                        badgeValue = v1,
                                        buttonRef = a1.buttonRef,
                                    }
                                ),
                            }
                        ),
                        Content = React.createElement(
                            Popover.Content,
                            {
                                hasArrow = true,
                                side = PopoverSide.Bottom,
                                align = PopoverAlign.End,
                                onPressedOutside = onPopoverDismiss,
                                backgroundStyle = v3.Color.Surface.Surface_200,
                            },
                            {DisplayStreamNotifications = v6}
                        ),
                    }
                ))
            end

            return (React.createElement(
                UtilityActionIcon,
                {
                    icon = BellIconOpen,
                    onActivated = onBellActivated,
                    badgeValue = v1,
                    buttonRef = a1.buttonRef,
                },
                {DisplayStreamNotifications = v6}
            ))
        end

        return (React.createElement(
            IconButton,
            {
                size = UDim2.new(0, v4, 1, 0),
                icon = u112,
                iconSize = IconSize.Medium,
                layoutOrder = layoutOrder or 3,
                onActivated = onBellActivated,
                buttonRef = a1.buttonRef,
            },
            {
                notificationBadge = if ThirdPartyUserService
                    and ThirdPartyUserService:IsChatRestrictionSupported()
                        and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                            ~= Enum.ChatRestrictionStatus.NotRestricted
                    or not (u93 > 0) then
                    nil
                else
                    React.createElement(
                        Badge,
                        {
                            position = UDim2.new(0.5, 0, 0.5, 0),
                            anchorPoint = Vector2.new(0, 1),
                            value = u93,
                            badgeVariant = BadgeVariant.Alert,
                        }
                    ),
            },
            {v6}
        ))
    end

    local v8 = React.createElement(
        Foundation.View,
        {
            tag = "auto-xy radius-circle",
            LayoutOrder = layoutOrder or 3,
            ref = a1.buttonRef,
            testId = a1.testId,
        },
        {
            IconButton = React.createElement(
                Foundation.IconButton,
                {
                    ZIndex = 1,
                    isCircular = true,
                    icon = Foundation.Enums.IconName.Bell,
                    onActivated = onBellActivated,
                }
            ),
            Badge = if ThirdPartyUserService
                and ThirdPartyUserService:IsChatRestrictionSupported()
                    and ThirdPartyUserService.FriendCommunicationRestrictionStatus
                        ~= Enum.ChatRestrictionStatus.NotRestricted
                or not (u93 > 0) then
                nil
            else
                React.createElement(
                    Foundation.StatusIndicator,
                    {
                        ZIndex = 2,
                        max = 99,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.fromScale(0.5, 0.5),
                        variant = Foundation.Enums.StatusIndicatorVariant.Emphasis,
                        value = u93,
                    }
                ),
            DisplayStreamNotifications = if u84 then nil else v6,
        }
    )

    if isAppNavEnabled() and u84 then
        return (React.createElement(
            Popover.Root,
            {isOpen = u78},
            {
                Anchor = React.createElement(
                    Popover.Anchor,
                    nil,
                    {BellIcon = v8}
                ),
                Content = React.createElement(
                    Popover.Content,
                    {
                        hasArrow = true,
                        side = PopoverSide.Bottom,
                        align = PopoverAlign.End,
                        onPressedOutside = onPopoverDismiss,
                        backgroundStyle = v3.Color.Surface.Surface_200,
                    },
                    {DisplayStreamNotifications = v6}
                ),
            }
        ))
    end

    return v8
end

if GetFFlagNotificationsComplianceShouldRestrictStream() then
    v1 = RoactAppPolicy.connect(function(a1, a2) -- Line: 416
        return {shouldRestrictStream = a1.getNotificationsCanReceiveStream() or false}
    end)(v1)
end

return v1