-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.MuteVolumeButton
-- Decompile time: 28.34 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local PeopleService = require(Parent.PeopleService)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = PeopleService.getService("Flags").FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local ENTRY_POINT = PeopleService.getService("Constants").ANALYTICS.ENTRY_POINT
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ControlState = Foundation.Enums.ControlState
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local useSignalState = SignalsReact.useSignalState
local VoiceVolumePopover = require(PeopleReactView.Components.Buttons.VoiceVolumePopover)
local u51 = Signals.createSignal("")
local u54 = Signals.createSignal(false)
local u57 = React.memo(function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), useSignalState (val), u51 (val), u54 (val), React (val), Foundation (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useSignalState(a1.animatedIcon or u51)
    local v3 = useSignalState(a1.isGrayedOut or u54)

    if v2 ~= "" then
        return (React.createElement(
            Foundation.Icon,
            {
                name = v2,
                size = IconSize.Medium,
                style = {
                    Transparency = if not v3 then nil else v1.Color.Common.Shadow.Transparency,
                },
            }
        ))
    end

    return nil
end)

return function(a1)
    -- Line: 65
    -- upvalues: useTokens (val), React (val), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val)
    -- upvalues: ControlState (val), useCursor (val), PeopleService (val), ENTRY_POINT (val), View (val)
    -- upvalues: StateLayerAffordance (val), u57 (val), Foundation (val), IconName (val), IconSize (val)
    -- upvalues: VoiceVolumePopover (val)
    -- types: a1: table
    local v1, v2
    local u2 = useTokens()
    local XXSmall = u2.Gap.XXSmall
    local config = a1.config
    local v3, u10 = React.useState(false)
    local u17 = nil

    if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        u17 = React.useRef(false)
    end

    local v4, u23 = React.useState(ControlState.Initialize)
    local v5, u29 = React.useState(ControlState.Initialize)
    local v6 = useCursor({
        radius = UDim.new(0, u2.Radius.Medium),
        offset = u2.Size.Size_150,
        borderWidth = u2.Stroke.Thicker,
    })
    local useCallback = React.useCallback
    local v7 = {config.onActivated, a1.entryPoint}
    local v8 = useCallback(
        function() -- Line: 84; upvalues: config (val), a1 (val)
            config.onActivated(a1.entryPoint)
        end,
        v7
    )

    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        v1 = React.useCallback(
            function() -- Line: 104; upvalues: u10 (val)
                u10(function(a1) -- Line: 105
                    return not a1
                end)
            end,
            {}
        )
    else
        local useCallback_2 = React.useCallback
        v2 = {a1.entryPoint, a1.userId}
        v1 = useCallback_2(
            function()
                -- Line: 90
                -- upvalues: a1 (val), u17 (ref), PeopleService (upval), ENTRY_POINT (upval), u10 (val)
                if a1.userId ~= nil and u17 then
                    local v1 = not u17.current
                    u17.current = v1

                    if v1 then
                        (PeopleService.getService("PeopleAnalyticsManager")):recordPerUserVoiceVolumeUiOpened(a1.entryPoint or ENTRY_POINT.PEOPLE_LIST)
                    end

                    u10(v1)
                end
            end,
            v2
        )
    end

    v7 = React.useCallback(
        function()
            -- Line: 111
            -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (upval), u17 (ref), u10 (val)
            if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry and u17 then
                u17.current = false
            end

            u10(false)
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v9 = {a1.onButtonMount, a1.muteButtonName}
    local v10 = useCallback_5(
        function(a1_2) -- Line: 118; upvalues: a1 (val); types: a1_2: userdata?
            if a1.onButtonMount then
                a1.onButtonMount(a1_2, a1.muteButtonName)
            end
        end,
        v9
    )
    local useCallback_6 = React.useCallback
    local v11 = {a1.onButtonMount, a1.volumeButtonName}
    v2 = useCallback_6(
        function(a1_2) -- Line: 124; upvalues: a1 (val); types: a1_2: userdata?
            if a1.onButtonMount then
                a1.onButtonMount(a1_2, a1.volumeButtonName)
            end
        end,
        v11
    )
    v9 = React.useCallback(
        function(a1) -- Line: 130; upvalues: u23 (val)
            u23(a1)
        end,
        {}
    )
    v11 = React.useCallback(
        function(a1) -- Line: 134; upvalues: u29 (val)
            u29(a1)
        end,
        {}
    )
    local v12 = v3 and a1.userId ~= nil
    local Size_1000 = u2.Size.Size_1000
    local Size_1000_2 = u2.Size.Size_1000
    local LayoutOrder = a1.LayoutOrder or config.layoutOrder

    local function getInteractionOverlayStyle(a1) -- Line: 144; upvalues: ControlState (upval), u2 (val)
        if a1 == ControlState.Pressed then
            return u2.Color.State.Press
        end

        if a1 == ControlState.Hover then
            return u2.Color.State.Hover
        end

        return nil
    end

    local Press = if v4 ~= ControlState.Pressed then
        if v4 ~= ControlState.Hover then nil else u2.Color.State.Hover
    else
        u2.Color.State.Press
    local Press_2 = if v5 ~= ControlState.Pressed then
        if v5 ~= ControlState.Hover then nil else u2.Color.State.Hover
    else
        u2.Color.State.Press
    local v13 = React.createElement(
        View,
        {
            tag = "size-1000-1000",
            onActivated = v8,
            onStateChanged = v9,
            selection = {SelectionImageObject = v6},
            LayoutOrder = LayoutOrder,
            ref = v10,
            stateLayer = {affordance = StateLayerAffordance.None},
        },
        {
            Background = React.createElement(
                View,
                {tag = "radius-left-medium size-1000-1000 bg-action-standard"},
                {
                    StateOverlay = if not Press then
                        nil
                    else
                        React.createElement(
                            View,
                            {tag = "radius-left-medium size-full", backgroundStyle = Press}
                        ),
                }
            ),
            IconOverlay = React.createElement(
                View,
                {tag = "row align-x-center align-y-center size-full", ZIndex = 2, Active = false},
                {
                    Icon = React.createElement(
                        u57,
                        {
                            animatedIcon = config.animatedIcon,
                            isGrayedOut = config.isGrayedOut,
                        }
                    ),
                }
            ),
        }
    )
    local createElement_6 = React.createElement
    local v14 = {
        tag = "size-1000-1000",
        onActivated = v1,
        onStateChanged = v11,
        selection = {SelectionImageObject = v6},
        LayoutOrder = LayoutOrder + 1,
        ref = v2,
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v15 = {
        Background = React.createElement(
            View,
            {tag = "radius-right-medium size-1000-1000 bg-action-standard"},
            {
                StateOverlay = if not Press_2 then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "radius-right-medium size-full", backgroundStyle = Press_2}
                    ),
            }
        ),
    }
    local createElement_9 = React.createElement
    local v16 = {}
    local createElement_10 = React.createElement
    local Icon = Foundation.Icon
    local v17 = {}
    local ChevronSmallUp = if not v12 then IconName.ChevronSmallDown else IconName.ChevronSmallUp
    v17.name = ChevronSmallUp
    v17.size = IconSize.Large
    v16.ChevronIcon = createElement_10(Icon, v17)
    v15.IconOverlay = createElement_9(
        View,
        {
            tag = "row align-x-center align-y-center size-full padding-right-xxsmall",
            ZIndex = 2,
            Active = false,
        },
        v16
    )

    return (React.createElement(
        VoiceVolumePopover,
        {
            userId = a1.userId,
            isOpen = v12,
            onClose = v7,
            layoutOrder = LayoutOrder,
            muteHalf = v13,
            chevronHalf = createElement_6(View, v14, v15),
            pillWidth = Size_1000 * 2 + XXSmall,
            pillHeight = Size_1000_2,
            alignOffset = Size_1000 + XXSmall,
            isMutedByLocalUser = config.isGrayedOut,
            entryPoint = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
                nil
            else
                a1.entryPoint,
        }
    ))
end