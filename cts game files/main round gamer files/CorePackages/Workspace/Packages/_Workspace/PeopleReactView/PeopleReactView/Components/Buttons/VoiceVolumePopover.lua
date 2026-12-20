-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.VoiceVolumePopover
-- Decompile time: 27.85 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local PeopleService = require(Parent.PeopleService)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Popover = Foundation.Popover
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Radius = Foundation.Enums.Radius
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted = require(PeopleReactView.Flags.FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted)
local FFlagVoiceChatVolumePerUserMuteVolumeSync = require(PeopleReactView.Flags.FFlagVoiceChatVolumePerUserMuteVolumeSync)
local FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView = PeopleService.getService("Flags").FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView
local useDismissWhenOutOfView = require(PeopleReactView.Hooks.useDismissWhenOutOfView)
local FFlagPeoplePageFlipVolumePopoverToFitViewport = PeopleService.getService("Flags").FFlagPeoplePageFlipVolumePopoverToFitViewport
local usePopoverSideToFitScrollingViewport = require(PeopleReactView.Hooks.usePopoverSideToFitScrollingViewport)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = PeopleService.getService("Flags").FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local VOICE_VOLUME = PeopleService.getService("Constants").VOICE_CHAT.VOICE_VOLUME
local ENTRY_POINT = PeopleService.getService("Constants").ANALYTICS.ENTRY_POINT
local u90 = Signals.createSignal(false)

return function(a1)
    -- Line: 66
    -- upvalues: useTokens (val), useLocalization (val), React (val), PeopleService (val)
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), ENTRY_POINT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), useSignalState (val), u90 (val)
    -- upvalues: useScaledValue (val), FFlagPeoplePageFlipVolumePopoverToFitViewport (val), VOICE_VOLUME (val)
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), FFlagVoiceChatVolumePerUserMuteVolumeSync (val)
    -- upvalues: FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView (val), useDismissWhenOutOfView (val)
    -- upvalues: usePopoverSideToFitScrollingViewport (val), PopoverSide (val), Popover (val), View (val)
    -- upvalues: PopoverAlign (val), Radius (val), Text (val), Foundation (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local v5 = useLocalization({voiceChatVolume = "CoreScripts.InGameMenu.VoiceChatVolumeLower"})
    local u10 = React.useMemo(
        function() -- Line: 72; upvalues: PeopleService (upval)
            return PeopleService.getService("PeopleVoiceChatStore")
        end,
        {}
    )
    local u21 = nil
    local u26 = nil
    local u37 = nil
    local u42 = nil

    if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        u21 = React.useMemo(
            function() -- Line: 81; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleAnalyticsManager")
            end,
            {}
        )
        u26 = a1.entryPoint or ENTRY_POINT.PEOPLE_LIST
        local getPlayerIsLocalMuted = u10.getPlayerIsLocalMuted
        local useCallback = React.useCallback
        local v6 = {a1.userId, getPlayerIsLocalMuted}
        u37 = useCallback(
            function() -- Line: 86; upvalues: a1 (val), getPlayerIsLocalMuted (val)
                if a1.userId and getPlayerIsLocalMuted then
                    return getPlayerIsLocalMuted(a1.userId)(false)
                end

                return false
            end,
            v6
        )
        u42 = React.useRef(nil)
    end

    local v7 = false

    if FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
        v7 = useSignalState(a1.isMutedByLocalUser or u90)
    end

    local v8 = FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted and v7
    local v9 = useScaledValue(260)
    local Size_2800 = if not FFlagPeoplePageFlipVolumePopoverToFitViewport then
        nil
    else
        v4.Size.Size_2800
    local u70 = React.useRef(false)
    local useCallback_2 = React.useCallback
    local v10 = {a1.userId, u10}
    local u84 = useCallback_2(
        function() -- Line: 109; upvalues: a1 (val), u10 (val), VOICE_VOLUME (upval)
            if a1.userId and u10.getPlayerVoiceVolume then
                return u10.getPlayerVoiceVolume(a1.userId)
            end

            return VOICE_VOLUME.DEFAULT
        end,
        v10
    )
    local v11, u90_2 = React.useBinding(u84())
    local useEffect = React.useEffect
    local v12 = {a1.isOpen, a1.userId, u84, u10}

    useEffect(
        function()
            -- Line: 118
            -- upvalues: a1 (val), u70 (val), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (upval)
            -- upvalues: u42 (ref), u90_2 (val), u84 (val), u10 (val)
            if a1.isOpen and a1.userId then
                u90_2(u84())

                if u10.subscribePlayerVoiceVolume then
                    return u10.subscribePlayerVoiceVolume(
                        a1.userId,
                        function(a1) -- Line: 129; upvalues: u70 (upval), u90_2 (upval)
                            if not u70.current then
                                u90_2(a1)
                            end
                        end
                    )
                end

                return
            end

            u70.current = false

            if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry and u42 then
                u42.current = nil
            end
        end,
        v12
    )

    local useCallback_3 = React.useCallback
    v12 = {a1.userId, u10}
    local v13 = useCallback_3(
        function(a1_2) -- Line: 138; upvalues: u90_2 (val), a1 (val), u10 (val); types: a1_2: number
            u90_2(a1_2)

            if a1.userId and u10.setPlayerVoiceVolume then
                u10.setPlayerVoiceVolume(a1.userId, a1_2)
            end
        end,
        v12
    )

    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        v1 = React.useCallback(
            function() -- Line: 159; upvalues: u70 (val)
                u70.current = true
            end,
            {}
        )
    else
        v2 = {u84, u37, u21, u26, u42}
        v1 = React.useCallback(
            function() -- Line: 147; upvalues: u70 (val), u21 (ref), u42 (ref), u37 (ref), u26 (ref), u84 (val)
                u70.current = true

                if u21 and u42 and u37 and u26 then
                    u42.current = {
                        oldVolume = u84(),
                        wasMutedAtStart = u37(),
                        startTimestampMs = DateTime.now().UnixTimestampMillis,
                    }
                    u21:trackPerUserVoiceVolumeSliderTouch(u26)
                end
            end,
            v2
        )
    end

    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        v3 = {u84}
        v12 = React.useCallback(
            function()
                -- Line: 211
                -- upvalues: u70 (val), FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u90_2 (val), u84 (val)
                u70.current = false

                if FFlagVoiceChatVolumePerUserMuteVolumeSync then
                    return
                end

                u90_2(u84())
            end,
            v3
        )
    else
        local useCallback_6 = React.useCallback
        v3 = {u84, u21, a1.userId, u26, u42, u10}
        v12 = useCallback_6(
            function()
                -- Line: 167
                -- upvalues: u70 (val), u21 (ref), a1 (val), u42 (ref), u26 (ref), u84 (val), EngineFeature (upval)
                -- upvalues: RbxAnalyticsService (upval), u10 (val), FFlagVoiceChatVolumePerUserMuteVolumeSync (upval)
                -- upvalues: u90_2 (val)
                u70.current = false

                if u21 and a1.userId and u42 and u26 then
                    local current = u42.current
                    u42.current = nil

                    if current then
                        local v1 = u84()
                        local PlaySessionId = if not EngineFeature then
                            nil
                        else
                            RbxAnalyticsService:GetPlaySessionId()

                        u21:trackPerUserVoiceVolumeChanged({
                            entryPoint = u26,
                            targetUserId = a1.userId,
                            oldVolume = current.oldVolume,
                            newVolume = v1,
                            wasMutedAtStart = current.wasMutedAtStart,
                            playSessionId = PlaySessionId,
                            voiceSessionId = if not u10.getVoiceSessionId then nil else u10.getVoiceSessionId(),
                            dragDurationMs = math.max(0, (DateTime.now()).UnixTimestampMillis - current.startTimestampMs),
                        })
                    end
                end

                if FFlagVoiceChatVolumePerUserMuteVolumeSync then
                    return
                end

                u90_2(u84())
            end,
            v3
        )
    end

    local useCallback_8 = React.useCallback
    v3 = {a1.onClose}
    local v14 = useCallback_8(
        function() -- Line: 220; upvalues: a1 (val)
            if a1.onClose then
                a1.onClose()
            end
        end,
        v3
    )
    v2 = nil

    if FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView or FFlagPeoplePageFlipVolumePopoverToFitViewport then
        v2 = React.useRef(nil)
    end

    if FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView then
        useDismissWhenOutOfView(a1.isOpen, v14, v2)
    end

    local v15 = nil
    local v16 = nil

    if FFlagPeoplePageFlipVolumePopoverToFitViewport then
        local u208 = React.useRef(nil)
        local v17, v18 = React.useState(0)
        local u215 = v18
        v15 = React.useCallback(
            function(a1) -- Line: 245; upvalues: u208 (ref), u215 (ref); types: a1: userdata?
                local v1 = u208

                if v1.current then
                    v1.current:Disconnect()

                    v1.current = nil
                end

                local u8 = u215

                if a1 == nil then
                    u8(0)
                    return
                end

                u8(a1.AbsoluteSize.Y)

                v1.current = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 259
                    -- upvalues: u8 (val), a1 (val)
                    u8(a1.AbsoluteSize.Y)
                end)
            end,
            {}
        )

        React.useEffect(
            function() -- Line: 264; upvalues: u208 (ref)
                return function() -- Line: 265; upvalues: u208 (upval)
                    local v1 = u208

                    if v1.current then
                        v1.current:Disconnect()

                        v1.current = nil
                    end
                end
            end,
            {}
        )

        v17 = math.max(Size_2800, v17)
        v16 = usePopoverSideToFitScrollingViewport(a1.isOpen, PopoverSide.Top, v2, v17, v4.Stroke.Standard + v4.Padding.Small)
    end

    local createElement = React.createElement
    local Root = Popover.Root
    local v19 = {isOpen = a1.isOpen}
    local v20 = {}
    local createElement_2 = React.createElement
    local Anchor = Popover.Anchor
    local v21 = {}
    local createElement_3 = React.createElement
    local v22 = {
        tag = "row gap-xxsmall",
        Size = UDim2.fromOffset(a1.pillWidth, a1.pillHeight),
        LayoutOrder = a1.layoutOrder,
    }
    v22.ref = if FFlagPeoplePageDismissVolumePopoverOnScrollOutOfView then
        v2
    else
        if not FFlagPeoplePageFlipVolumePopoverToFitViewport then nil else v2
    v21.Pill = createElement_3(
        View,
        v22,
        {MuteHalf = a1.muteHalf, ChevronHalf = a1.chevronHalf}
    )
    v20.Anchor = createElement_2(Anchor, nil, v21)
    v20.Content = React.createElement(
        Popover.Content,
        {
            hasArrow = false,
            side = {
                position = if not FFlagPeoplePageFlipVolumePopoverToFitViewport then PopoverSide.Top else v16,
                offset = v4.Stroke.Standard + v4.Padding.Small,
            },
            align = {position = PopoverAlign.Start, offset = a1.alignOffset or 0},
            onPressedOutside = v14,
            backgroundStyle = {Transparency = 1, Color3 = v4.Color.Surface.Surface_100.Color3},
            radius = Radius.Medium,
        },
        {
            Container = React.createElement(
                View,
                {
                    tag = "col gap-medium auto-y padding-large stroke-standard stroke-default radius-medium bg-surface-100",
                    Size = UDim2.new(0, v9, 0, 0),
                    ref = if not FFlagPeoplePageFlipVolumePopoverToFitViewport then nil else v15,
                },
                {
                    Content = React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y padding-x-medium padding-y-small"},
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    Text = v5.voiceChatVolume,
                                    tag = {
                                        ["auto-xy text-body-medium content-muted"] = v8,
                                        ["auto-xy text-body-medium content-emphasis"] = not v8,
                                    },
                                }
                            ),
                            VolumeSlider = React.createElement(
                                Foundation.Slider,
                                {
                                    isContained = true,
                                    step = 0.1,
                                    key = if not FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
                                        nil
                                    else
                                        if not v8 then "enabled" else "disabled",
                                    value = v11,
                                    range = NumberRange.new(VOICE_VOLUME.MIN, VOICE_VOLUME.MAX),
                                    knobVisibility = Foundation.Enums.Visibility.Always,
                                    isDisabled = v8,
                                    onValueChanged = v13,
                                    onDragStarted = v1,
                                    onDragEnded = v12,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )

    return (createElement(Root, v19, v20))
end