-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.CallPipContainer
-- Decompile time: 17.16 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FriendsCallingService = game:GetService("FriendsCallingService")
local FloatingWindow = require(Parent.FloatingWindow)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local FriendsCallingExternalContext = require(FriendsCalling.Contexts.FriendsCallingExternalContext)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)
local CollapsedCallOverlay = require(script.Parent.CollapsedCallOverlay)
local ExpandedCallOverlay = require(script.Parent.ExpandedCallOverlay)
local resolveCardLayout = require(script.Parent.resolveCardLayout)
local useCallPipViewModel = require(script.Parent.useCallPipViewModel)
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local useDeviceInsets = Responsive.useDeviceInsets
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useTokens = Foundation.Hooks.useTokens
local u90 = UDim2.fromOffset(120, 160)
local u94 = UDim2.fromOffset(44, 120)

local function renderStashedContent(a1, a2, a3)
    -- Line: 42
    -- upvalues: u94 (val), React (val), Foundation (val), FloatingWindow (val), passInputThrough (val)
    -- types: a2: function, a3: number
    local v1 = u94.X.Offset - a3
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, if a1 ~= FloatingWindow.Edge.Left then 0 else v1),
                PaddingRight = UDim.new(0, if a1 ~= FloatingWindow.Edge.Right then 0 else v1),
            }
        ),
    }
    local createElement_3 = React.createElement
    local Icon = Foundation.Icon
    local v3 = {}
    local ChevronLargeRight = if a1 ~= FloatingWindow.Edge.Left then
        Foundation.Enums.IconName.ChevronLargeLeft
    else
        Foundation.Enums.IconName.ChevronLargeRight
    v3.name = ChevronLargeRight
    v3.ref = passInputThrough
    v3.size = Foundation.Enums.IconSize.XLarge
    v2.Icon = createElement_3(Icon, v3)

    return createElement(
        View,
        {
            tag = "size-full col align-x-center align-y-center radius-large clip bg-surface-200 stroke-standard stroke-default",
            testId = "friends-calling-pip-stashed",
            ref = a2,
        },
        v2
    )
end

local function toggleMicrophone(a1) -- Line: 67; upvalues: FriendsCallingService (val); types: a1: boolean
    FriendsCallingService:SetMuted(a1)
end

local function toggleConversationAudio(a1) -- Line: 71; upvalues: FriendsCallingService (val); types: a1: boolean
    FriendsCallingService:SetVolume(if not a1 then 0.5 else 0)
end

return function(a1)
    -- Line: 94
    -- upvalues: useCallPipViewModel (val), useTokens (val), useDeviceInsets (val), useDeviceOrientation (val)
    -- upvalues: DeviceOrientationMode (val), React (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val), FriendsCallingService (val)
    -- upvalues: FriendsCallingExternalContext (val), FriendsCallingParticipantStatus (val)
    -- upvalues: GetFriendsCallingStore (val), toggleConversationAudio (val), FloatingWindow (val)
    -- upvalues: resolveCardLayout (val), ExpandedCallOverlay (val), CollapsedCallOverlay (val)
    -- upvalues: renderStashedContent (val), u94 (val), u90 (val)
    -- types: a1: table
    local v1
    local host = a1.host
    local u4 = useCallPipViewModel(a1.call)
    local isExpanded = u4.isExpanded
    local isRinging = u4.isRinging
    local participants = u4.participants
    local v2 = useTokens()
    local v3 = useDeviceInsets()
    local v4 = useDeviceOrientation() ~= DeviceOrientationMode.Landscape
    local v5, u22 = React.useState(nil)
    local v6 = React.useCallback(
        function(a1) -- Line: 105; upvalues: u22 (val); types: a1: userdata?
            u22(a1)
        end,
        {}
    )
    local callId = a1.call.callId
    local v7 = {callId}
    local v8 = React.useCallback(
        function()
            -- Line: 109
            -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val), FriendsCallingService (upval)
            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.UserEndCall,
                    FriendsCallingTelemetryEventType.UserAction,
                    callId,
                    {reason = "LuaEndAction"}
                )
            end

            FriendsCallingService:EndCall(callId, "LuaEndAction")
        end,
        v7
    )
    local v9 = FriendsCallingExternalContext.useFriendsCallingExternal()
    local tryMuteExperienceVoice = v9.tryMuteExperienceVoice
    local onOpenChat = v9.onOpenChat
    local conversationId = a1.call.conversationId
    local useCallback_3 = React.useCallback
    local v10 = {conversationId, onOpenChat, u4.onCollapse}
    local v11 = useCallback_3(
        function() -- Line: 127; upvalues: onOpenChat (val), conversationId (val), u4 (val)
            if onOpenChat ~= nil and conversationId ~= "" then
                u4.onCollapse()
                onOpenChat(conversationId)
            end
        end,
        v10
    )
    local status = if not u4.selfParticipant then nil else u4.selfParticipant.status
    local v12 = if not FFlagFriendsCallingDebugTraceLua then
        {status, tryMuteExperienceVoice}
    else
        {callId, status, tryMuteExperienceVoice}

    React.useEffect(
        function()
            -- Line: 136
            -- upvalues: status (val), FriendsCallingParticipantStatus (upval), FFlagFriendsCallingDebugTraceLua (upval)
            -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
            -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), callId (val)
            -- upvalues: tryMuteExperienceVoice (val)
            if status == FriendsCallingParticipantStatus.Joined then
                if FFlagFriendsCallingDebugTraceLua then
                    logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.AutoMuteExperienceVoice, FriendsCallingTelemetryEventType.CheckPoint, callId)
                end

                tryMuteExperienceVoice(false)
            end
        end,
        v12
    )

    v12 = {callId, tryMuteExperienceVoice}
    v10 = React.useCallback(
        function(a1)
            -- Line: 155
            -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val), tryMuteExperienceVoice (val)
            -- upvalues: GetFriendsCallingStore (upval), FriendsCallingService (upval)
            -- types: a1: boolean
            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.UserSetMuted,
                    FriendsCallingTelemetryEventType.UserAction,
                    callId,
                    {muted = a1}
                )
            end

            if not a1 then
                tryMuteExperienceVoice(true)

                if (GetFriendsCallingStore(false).getCallId(false)) ~= callId then
                    if FFlagFriendsCallingDebugTraceLua then
                        logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UnmuteAbortedCallChanged, FriendsCallingTelemetryEventType.Error, callId)
                    end

                    return
                end
            end

            FriendsCallingService:SetMuted(a1)
        end,
        v12
    )
    local v13 = toggleConversationAudio

    if FFlagFriendsCallingDebugTraceLua then
        local v14 = {callId}
        v13 = React.useCallback(
            function(a1)
                -- Line: 186
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val), FriendsCallingService (upval)
                -- types: a1: boolean
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.UserSetVolume,
                    FriendsCallingTelemetryEventType.UserAction,
                    callId,
                    {muted = a1, volume = if not a1 then 0.5 else 0}
                )

                FriendsCallingService:SetVolume(if not a1 then 0.5 else 0)
            end,
            v14
        )
    end

    local volume = a1.call.volume
    local u101, u102 = React.useState(nil)
    local u107 = React.useCallback(
        function(a1) -- Line: 202; upvalues: u102 (val), FloatingWindow (upval)
            u102(if a1.kind ~= FloatingWindow.PlacementKind.Stashed then nil else a1.edge)
        end,
        {}
    )
    local v15 = u107

    if FFlagFriendsCallingDebugTraceLua then
        v1 = {callId, u107}
        v15 = React.useCallback(
            function(a1)
                -- Line: 209
                -- upvalues: u107 (val), FloatingWindow (upval), logFriendsCallingTelemetry (upval)
                -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
                -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val)
                u107(a1)

                local v1 = {kind = tostring(a1.kind)}

                if a1.kind == FloatingWindow.PlacementKind.Stashed then
                    v1.edge = tostring(a1.edge)
                elseif a1.kind == FloatingWindow.PlacementKind.CornerDocked then
                    v1.corner = tostring(a1.corner)
                end

                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipPlacementChanged, FriendsCallingTelemetryEventType.CheckPoint, callId, v1)
            end,
            v1
        )
        local u122 = React.useRef(false)
        local v16 = {callId, u101}

        React.useEffect(
            function()
                -- Line: 228
                -- upvalues: u122 (val), u101 (val), logFriendsCallingTelemetry (upval)
                -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
                -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val)
                if not u122.current and u101 == nil then
                    return
                end

                u122.current = true
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.PipStashed,
                    FriendsCallingTelemetryEventType.CheckPoint,
                    callId,
                    {edge = if u101 == nil then "none" else tostring(u101)}
                )
            end,
            v16
        )
    end

    local v17 = resolveCardLayout({
        deviceBounds = v3,
        topStaysOpen = host.isInExperience,
        isPortrait = v4,
        edgeMargin = v2.Padding.Medium,
    })
    local stashOptions = v17.collapsed.stashOptions

    if not isExpanded then
        v1 = React.createElement(
            CollapsedCallOverlay,
            {
                isRinging = isRinging,
                onDragInputTarget = v6,
                onToggleConversationAudio = v13,
                onToggleMicrophone = v10,
                participant = participants[1],
                selfParticipant = u4.selfParticipant,
                callVolume = volume,
            }
        )
    else
        local createElement = React.createElement
        local v18 = {
            connectedAt = u4.connectedAt,
            hasRoundedCorners = v17.expanded.hasRoundedCorners,
            isRinging = isRinging,
            onCollapse = u4.onCollapse,
            onDragInputTarget = v6,
            onEndCall = v8,
        }
        v18.onOpenChat = if conversationId == "" then nil else if onOpenChat == nil then nil else v11
        v18.onToggleConversationAudio = v13
        v18.onToggleMicrophone = v10
        v18.participants = participants
        v18.selfParticipant = u4.selfParticipant
        v18.callVolume = volume
        v18.topPadding = v17.expanded.topPadding
        v1 = createElement(ExpandedCallOverlay, v18)
    end

    local createElement_3 = React.createElement
    local Window = FloatingWindow.Window
    local v19 = {testId = "friends-calling-pip", behavior = FloatingWindow.Behaviors.CornerDock}
    local boundsInsets = if not isExpanded then
        v17.collapsed.boundsInsets
    else
        v17.expanded.boundsInsets
    v19.boundsInsets = boundsInsets
    v19.children = if u101 == nil then
        v1
    else
        renderStashedContent(u101, v6, stashOptions.visiblePixels)
    v19.displayOrder = host.displayOrder
    v19.dragInputTarget = v5
    v19.dragThreshold = if u101 == nil then nil else 10
    v19.draggable = not (isExpanded and v4)
    v19.enableStash = not isExpanded
    v19.initialCenter = UDim2.fromScale(0.85, 0.2)
    v19.onActivated = if not isExpanded then u4.onExpand else nil
    v19.onPlacementChanged = v15
    v19.screenInsets = Enum.ScreenInsets.None
    v19.size = if u101 == nil then if not isExpanded then u90 else v17.expanded.size else u94
    v19.stashOptions = stashOptions

    return createElement_3(Window, v19)
end