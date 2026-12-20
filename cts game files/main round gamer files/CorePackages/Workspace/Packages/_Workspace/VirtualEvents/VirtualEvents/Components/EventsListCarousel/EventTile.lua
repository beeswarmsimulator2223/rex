-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventsListCarousel.EventTile
-- Decompile time: 22.68 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local React = require(Parent.React)
local GameTile = require(Parent.GameTile)

require(Parent.GraphQLServer)

local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local GamePlayButton = require(Parent.GamePlayButton)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local Style = require(Parent.Style)
local useTextSizeOffset = require(Parent.UIBlox).Core.Style.useTextSizeOffset
local useDesignTokens = Style.useDesignTokens
local HoldDetector = require(Parent.HoldToPlay).HoldDetector
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local GameTileView = GameTile.GameTileView
local GridTileTextFooter = GameTile.GridTileTextFooter
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local FooterCornerButtonStyle = GameTile.FooterCornerButtonStyle
local usePlayButtonState = GamePlayButton.usePlayButtonState
local PlayButtonStates = GamePlayButton.PlayButtonStates
local formatDateLocalized = require(VirtualEvents.Common.formatDateLocalized)
local getVirtualEventDates = require(VirtualEvents.Common.getVirtualEventDates)
local fetchEventThumbnail = require(VirtualEvents.Common.fetchEventThumbnail)
local getEventCtaButtonState = require(VirtualEvents.Common.getEventCtaButtonState)
local EventWideFooterButton = require(VirtualEvents.Components.EventsListCarousel.EventWideFooterButton)
local useEffect = React.useEffect
local useState = React.useState
local useMemo = React.useMemo
local useCallback = React.useCallback
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagLuaAppSduiEventDetailsEnabled = (require(Parent.SharedFlags)).FFlagLuaAppSduiEventDetailsEnabled

local function u95() -- Line: 63
end

return function(a1)
    -- Line: 67
    -- upvalues: useDesignTokens (val), useTextSizeOffset (val), getVirtualEventDates (val), useMemo (val)
    -- upvalues: FooterCornerButtonStyle (val), useRoactService (val), RoactNetworking (val), usePlayButtonState (val)
    -- upvalues: PlayButtonStates (val), GetFFlagIsSquadEnabled (val), useLocalization (val), useCallback (val)
    -- upvalues: React (val), useEffect (val), FFlagLuaAppSduiEventDetailsEnabled (val), formatDateLocalized (val)
    -- upvalues: NotificationModalsManager (val), useState (val), fetchEventThumbnail (val), ImpressionsTagUtility (val)
    -- upvalues: getEventCtaButtonState (val), FocusNavigationEventNameEnum (val), u95 (val), GameTileView (val)
    -- upvalues: GridTileTextFooter (val), GameTileThumbnailBadges (val), EventWideFooterButton (val)
    -- upvalues: HoldDetector (val)
    -- types: a1: table
    local HoldToNotifyMe, u100, v1
    local v2 = useDesignTokens()
    local v3 = useTextSizeOffset()
    local Event = a1.Event
    local u8 = getVirtualEventDates(Event)
    local u15 = u8.startDate.UnixTimestamp <= (DateTime.now()).UnixTimestamp
    local u19 = Event.userRsvpStatus == "going"
    local v4 = {u15, u19}
    local v5 = useMemo(
        function() -- Line: 75; upvalues: u15 (val), FooterCornerButtonStyle (upval), u19 (val)
            if u15 then
                return FooterCornerButtonStyle.Play
            end

            if u19 then
                return FooterCornerButtonStyle.Following
            end

            return FooterCornerButtonStyle.Follow
        end,
        v4
    )
    local u31 = useRoactService(RoactNetworking)
    v4 = usePlayButtonState(u31, a1.Event.universeId or "")
    local u50 = true

    if v4.playButtonState ~= PlayButtonStates.Playable then
        u50 = GetFFlagIsSquadEnabled()

        if u50 then
            u50 = v4.playButtonState == PlayButtonStates.PlayableWithParty
        end
    end

    local u53 = useLocalization({
        HappeningNow = "Feature.Home.Label.HappeningNow",
        DateAtTime = "Feature.VirtualEvents.Label.DateAtTime",
        ToastText = "Feature.VirtualEvents.Label.ReminderSetForEventTime",
    })
    local v6 = {u15, a1.onJoinEvent, a1.onRsvpChanged, Event.userRsvpStatus, Event, u50}
    local v7 = useCallback(
        function() -- Line: 96; upvalues: u50 (val), u15 (val), a1 (val), Event (val)
            if not u50 then
                return
            end

            if u15 then
                a1.onJoinEvent(Event)
                return
            end

            local v1 = if Event.userRsvpStatus == "going" then "notGoing" else "going"

            if a1.onRsvpChanged then
                a1.onRsvpChanged(Event, v1)
            end
        end,
        v6
    )
    local u72 = React.useRef(Event.userRsvpStatus)
    local v8 = {
        Event.userRsvpStatus,
        Event.displayTitle,
        u8.startDate,
        u53.DateAtTime,
        u53.ToastText,
        if not FFlagLuaAppSduiEventDetailsEnabled then
            nil
        else
            a1.suppressRsvpReminderToastBecauseEventDetailsFocused,
    }

    useEffect(
        function()
            -- Line: 118
            -- upvalues: FFlagLuaAppSduiEventDetailsEnabled (upval), a1 (val), u72 (val), Event (val)
            -- upvalues: formatDateLocalized (upval), u53 (val), u8 (val), NotificationModalsManager (upval)
            local v1

            if not FFlagLuaAppSduiEventDetailsEnabled then
                if u72.current and u72.current ~= "going" and Event.userRsvpStatus == "going" then
                    v1 = u53.ToastText:gsub(
                        "{(.-)}",
                        {
                            eventName = Event.displayTitle,
                            eventTime = formatDateLocalized(u53.DateAtTime, u8.startDate),
                        }
                    )
                    NotificationModalsManager.SetUIBloxToast({toastTitle = v1, sequenceNumber = DateTime.now().UnixTimestamp})
                end
            elseif not a1.suppressRsvpReminderToastBecauseEventDetailsFocused
                and u72.current
                and u72.current ~= "going"
                and Event.userRsvpStatus == "going" then
                v1 = u53.ToastText:gsub(
                    "{(.-)}",
                    {
                        eventName = Event.displayTitle,
                        eventTime = formatDateLocalized(u53.DateAtTime, u8.startDate),
                    }
                )
                NotificationModalsManager.SetUIBloxToast({toastTitle = v1, sequenceNumber = DateTime.now().UnixTimestamp})
            end

            u72.current = Event.userRsvpStatus
        end,
        v8
    )

    v6, u100 = useState(nil)
    local v9 = {Event.id, a1.DefaultThumbnail}

    useEffect(
        function() -- Line: 152; upvalues: fetchEventThumbnail (upval), u31 (val), Event (val), a1 (val), u100 (val)
            local u0 = true
            ;(fetchEventThumbnail(u31, Event.id, a1.DefaultThumbnail)):andThen(function(a1)
                -- Line: 154
                -- upvalues: u0 (ref), u100 (upval)
                if u0 then
                    u100(a1)
                end
            end)

            return function() -- Line: 159; upvalues: u0 (ref)
                u0 = false
            end
        end,
        v9
    )

    local u114 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v10 = {u114, a1.impressionsTag, a1.layoutOrder}

    useEffect_2(
        function() -- Line: 165; upvalues: ImpressionsTagUtility (upval), u114 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u114, a1.impressionsTag, a1.layoutOrder)
            return function() -- Line: 167; upvalues: ImpressionsTagUtility (upval), u114 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u114, a1.impressionsTag, a1.layoutOrder)
            end
        end,
        v10
    )

    v9 = React.useRef(nil)
    local u131 = React.useRef(false)
    local v11 = React.useCallback(
        function(a1) -- Line: 176; upvalues: u131 (val); types: a1: boolean
            u131.current = a1
        end,
        {}
    )
    local v12 = getEventCtaButtonState(v4)
    local isJoinEventDisabled = v12.isJoinEventDisabled
    local isRsvpDisabled = v12.isRsvpDisabled

    if v5 == FooterCornerButtonStyle.Follow then
        HoldToNotifyMe = FocusNavigationEventNameEnum.HoldToNotifyMe
        v1 = isRsvpDisabled
    elseif v5 ~= FooterCornerButtonStyle.Following then
        HoldToNotifyMe = FocusNavigationEventNameEnum.HoldToJoinEvent
        v1 = isJoinEventDisabled
    else
        HoldToNotifyMe = FocusNavigationEventNameEnum.HoldToUnfollowEvent
        v1 = isRsvpDisabled
    end

    local v13 = if not v1 then v7 else u95
    local v14 = {a1.onTileActivated, a1.Event}
    local v15 = useCallback(
        function() -- Line: 198; upvalues: u131 (val), a1 (val)
            if u131.current then
                return
            end

            a1.onTileActivated(a1.Event)
        end,
        v14
    )
    local createElement = React.createElement
    local v16 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        Size = a1.size,
        ref = u114,
    }
    local v17 = {}
    local createElement_2 = React.createElement
    local v18 = {
        imageAspectRatio = 1.7777777777777777,
        isContained = true,
        hidePlayButton = true,
        isHovered = false,
        forwardRef = v9,
        image = v6,
        backgroundStyle = a1.backgroundStyle,
        Size = UDim2.fromScale(1, 1),
        title = Event.displayTitle or "",
        onActivated = v15,
    }
    local createElement_3 = React.createElement
    local v19 = {useLargerFont = true}
    local displaySubtitle = Event.displaySubtitle or Event.displayDescription or ""
    v19.text = displaySubtitle
    v18.footerMetadata = createElement_3(GridTileTextFooter, v19)
    local createElement_4 = React.createElement
    v19 = {}
    local v20 = {}
    local v21 = {}
    local v22 = {tileBadgeType = "Text"}
    local HappeningNow = if not u15 then
        formatDateLocalized(u53.DateAtTime, u8.startDate)
    else
        u53.HappeningNow
    v22.text = HappeningNow
    v21[1] = v22
    v20.ImageTopLeft = v21
    v19.tileBadgesByPosition = v20
    v18.thumbnailOverlay = createElement_4(GameTileThumbnailBadges, v19)
    v18.extraFooterSpace = if a1.disableButtons then
        nil
    else
        v2.Size.Size_700 + v2.Size.Size_200
    v18.extraFooterContent = if a1.disableButtons then
        nil
    else
        React.createElement(
            EventWideFooterButton,
            {key = "WideFooterButton", buttonStyle = v5, disabled = v1, onActivated = v13}
        )
    v18.textSizeOffset = v3
    v17.GameTile = createElement_2(GameTileView, v18)
    v17.HoldDetector = if not v9 or not v9.current then
        nil
    else
        React.createElement(
            HoldDetector,
            {
                guiObject = v9.current,
                onHoldDetected = v13,
                setDisabledForHold = v11,
                keyCode = Enum.KeyCode.ButtonA,
                focusNavigationEventName = HoldToNotifyMe,
            }
        )

    return createElement("Frame", v16, v17)
end