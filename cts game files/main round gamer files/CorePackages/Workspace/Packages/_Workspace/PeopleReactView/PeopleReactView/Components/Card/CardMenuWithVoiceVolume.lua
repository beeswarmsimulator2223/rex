-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.CardMenuWithVoiceVolume
-- Decompile time: 17.54 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local PeopleService = require(Parent.PeopleService)
local InputSize = Foundation.Enums.InputSize
local Popover = Foundation.Popover
local Radius = Foundation.Enums.Radius
local Text = Foundation.Text
local View = Foundation.View
local BaseMenu = Foundation.UNSTABLE.BaseMenu
local useTokens = Foundation.Hooks.useTokens
local FFlagVoiceChatVolumePerUserMuteVolumeSync = require(PeopleReactView.Flags.FFlagVoiceChatVolumePerUserMuteVolumeSync)
local FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted = require(PeopleReactView.Flags.FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = PeopleService.getService("Flags").FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local ENTRY_POINT = PeopleService.getService("Constants").ANALYTICS.ENTRY_POINT
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")

local function VoiceVolumeSlider(a1)
    -- Line: 74
    -- upvalues: useLocalization (val), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val)
    -- upvalues: React (val), PeopleService (val), FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val)
    -- upvalues: ENTRY_POINT (val), EngineFeature (val), RbxAnalyticsService (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val), View (val), Text (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({volumeLabel = "CoreScripts.InGameMenu.GameSettings.Volume"})
    local u12 = nil
    local u17 = nil

    if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        u12 = React.useMemo(
            function() -- Line: 82; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleAnalyticsManager")
            end,
            {}
        )
        u17 = React.useRef(nil)
    end

    local v2 = FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted and a1.isMutedByLocalUser == true
    local u26 = React.useRef(false)
    local v3, u34 = React.useBinding(a1.getPlayerVoiceVolume(a1.userId))
    local useEffect = React.useEffect
    local v4 = {a1.userId, a1.subscribePlayerVoiceVolume}

    useEffect(
        function() -- Line: 94; upvalues: a1 (val), u26 (val), u34 (val)
            return a1.subscribePlayerVoiceVolume(
                a1.userId,
                function(a1) -- Line: 95; upvalues: u26 (upval), u34 (upval)
                    if not u26.current then
                        u34(a1)
                    end
                end
            )
        end,
        v4
    )

    return (React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-x-medium padding-y-small",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Title = React.createElement(
                Text,
                {
                    Text = v1.volumeLabel,
                    tag = {
                        ["auto-xy text-body-medium content-muted"] = v2,
                        ["auto-xy text-body-medium content-emphasis"] = not v2,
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
                        if not v2 then "enabled" else "disabled",
                    value = v3,
                    range = NumberRange.new(a1.voiceVolumeMin, a1.voiceVolumeMax),
                    knobVisibility = Foundation.Enums.Visibility.Always,
                    width = UDim.new(1, 0),
                    isDisabled = v2,
                    onValueChanged = React.useCallback(
                        function(a1_2) -- Line: 102; upvalues: u34 (val), a1 (val); types: a1_2: number
                            u34(a1_2)
                            a1.setPlayerVoiceVolume(a1.userId, a1_2)
                        end,
                        {a1.userId, a1.setPlayerVoiceVolume}
                    ),
                    onDragStarted = React.useCallback(
                        function()
                            -- Line: 108
                            -- upvalues: u26 (val)
                            -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (upval)
                            -- upvalues: u12 (ref), u17 (ref), a1 (val), ENTRY_POINT (upval)
                            u26.current = true

                            if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry and u12 and u17 then
                                local v1 = if not a1.getPlayerIsLocalMuted then
                                    a1.isMutedByLocalUser == true
                                else
                                    a1.getPlayerIsLocalMuted(a1.userId)
                                u17.current = {
                                    oldVolume = a1.getPlayerVoiceVolume(a1.userId),
                                    wasMutedAtStart = v1,
                                    startTimestampMs = DateTime.now().UnixTimestampMillis,
                                }

                                u12:trackPerUserVoiceVolumeSliderTouch(ENTRY_POINT.PEOPLE_CARD)
                            end
                        end,
                        {
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                a1.userId,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                a1.getPlayerVoiceVolume,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                a1.getPlayerIsLocalMuted,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                a1.isMutedByLocalUser,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                u12,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                u17,
                        }
                    ),
                    onDragEnded = React.useCallback(
                        function()
                            -- Line: 139
                            -- upvalues: u26 (val)
                            -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (upval)
                            -- upvalues: u12 (ref), u17 (ref), a1 (val), EngineFeature (upval)
                            -- upvalues: RbxAnalyticsService (upval), ENTRY_POINT (upval)
                            -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u34 (val)
                            u26.current = false

                            if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry and u12 and u17 then
                                local current = u17.current
                                u17.current = nil

                                if current then
                                    local v1 = a1.getPlayerVoiceVolume(a1.userId)
                                    local PlaySessionId = if not EngineFeature then
                                        nil
                                    else
                                        RbxAnalyticsService:GetPlaySessionId()

                                    u12:trackPerUserVoiceVolumeChanged({
                                        entryPoint = ENTRY_POINT.PEOPLE_CARD,
                                        targetUserId = a1.userId,
                                        oldVolume = current.oldVolume,
                                        newVolume = v1,
                                        wasMutedAtStart = current.wasMutedAtStart,
                                        playSessionId = PlaySessionId,
                                        voiceSessionId = if not a1.getVoiceSessionId then
                                            nil
                                        else
                                            a1.getVoiceSessionId(),
                                        dragDurationMs = math.max(0, (DateTime.now()).UnixTimestampMillis - current.startTimestampMs),
                                    })
                                end
                            end

                            if FFlagVoiceChatVolumePerUserMuteVolumeSync then
                                return
                            end

                            u34(a1.getPlayerVoiceVolume(a1.userId))
                        end,
                        {
                            a1.userId,
                            a1.getPlayerVoiceVolume,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                a1.getVoiceSessionId,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                u12,
                            if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                                nil
                            else
                                u17,
                        }
                    ),
                }
            ),
        }
    ))
end

return React.memo(function(a1)
    -- Line: 210
    -- upvalues: useTokens (val), React (val), BaseMenu (val), View (val), Text (val), VoiceVolumeSlider (val)
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), Popover (val), Foundation (val)
    -- upvalues: Radius (val), InputSize (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local Standard = v4.Stroke.Standard
    local v5 = {
        left = UDim.new(0, v4.Size.Size_250),
        right = UDim.new(0, v4.Size.Size_250),
        top = UDim.new(0, v4.Padding.XSmall),
        bottom = UDim.new(0, v4.Padding.XSmall),
    }
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in a1.menuGroups, v7, v8 do
        v1 = {}

        for k, n in j.items do
            v3 = tostring(n.id)
            v1[v3] = (React.createElement(
                BaseMenu.Item,
                {
                    LayoutOrder = k,
                    id = n.id,
                    text = n.text,
                    icon = n.icon,
                    onActivated = n.onActivated,
                }
            ))
        end

        if j.title ~= nil then
            v1.SectionTitle = React.createElement(
                View,
                {LayoutOrder = 0, tag = "row align-y-center size-full-0 auto-y", padding = v5},
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "fill auto-xy text-align-x-left text-truncate-end text-caption-small content-muted",
                            Text = j.title,
                        }
                    ),
                }
            )
        end

        if j.showVolumeSlider then
            v1.VoiceVolumeSlider = React.createElement(
                VoiceVolumeSlider,
                {
                    userId = v9.userId,
                    voiceVolumeMin = v9.voiceVolumeMin,
                    voiceVolumeMax = v9.voiceVolumeMax,
                    getPlayerVoiceVolume = v9.getPlayerVoiceVolume,
                    subscribePlayerVoiceVolume = v9.subscribePlayerVoiceVolume,
                    setPlayerVoiceVolume = v9.setPlayerVoiceVolume,
                    isMutedByLocalUser = v9.isMutedByLocalUser,
                    getPlayerIsLocalMuted = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                        nil
                    else
                        v9.getPlayerIsLocalMuted,
                    getVoiceSessionId = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                        nil
                    else
                        v9.getVoiceSessionId,
                    layoutOrder = #j.items + 1,
                }
            )
        end

        v2 = ("Group_%*"):format(i)
        v6[v2] = (React.createElement(
            BaseMenu.Group,
            {LayoutOrder = i},
            v1
        ))
    end

    return React.createElement(
        Popover.Root,
        {testId = "--foundation-menu", isOpen = v9.isOpen},
        {
            Anchor = React.createElement(Popover.Anchor, nil, v9.children),
            Content = React.createElement(
                Popover.Content,
                {
                    hasArrow = false,
                    side = {
                        position = Foundation.Enums.PopoverSide.Bottom,
                        offset = Standard + v4.Padding.Small,
                    },
                    align = Foundation.Enums.PopoverAlign.Start,
                    onPressedOutside = v9.onPressedOutside,
                    backgroundStyle = v4.Color.Surface.Surface_200,
                    radius = Radius.Medium,
                },
                {
                    Menu = React.createElement(
                        BaseMenu.Root,
                        {
                            size = InputSize.Medium,
                            onNestedLeafActivated = v9.onPressedOutside,
                            radius = Radius.Medium,
                        },
                        v6
                    ),
                }
            ),
        }
    )
end)