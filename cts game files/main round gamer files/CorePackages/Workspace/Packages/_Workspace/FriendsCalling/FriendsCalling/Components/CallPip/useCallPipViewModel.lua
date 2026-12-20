-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.useCallPipViewModel
-- Decompile time: 11.15 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfileStore = require(Parent.UserProfiles.Stores).UserProfileStore

require(FriendsCalling.Components.CallParticipant.CallParticipantCard)

local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local Logger = require(FriendsCalling.Logger)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase
local useSignalState = SignalsReact.useSignalState

local function isBeingRung(a1) -- Line: 39; upvalues: FriendsCallingParticipantStatus (val)
    return a1.status == FriendsCallingParticipantStatus.Ringing
end

local function toCard(a1, a2, a3)
    -- Line: 43
    -- upvalues: FriendsCallingParticipantStatus (val), FriendsCallingPhase (val)
    -- types: a3: table
    local v1 = a2.status == FriendsCallingParticipantStatus.Invited
    local v2 = a1.phase == FriendsCallingPhase.Ringing

    return {
        userId = a2.userId,
        name = a3[tostring(a2.userId)] or "",
        statusText = if not v2 then nil else "Ringing",
        isMuted = a2.status == FriendsCallingParticipantStatus.Muted,
        isSpeaking = a2.isSpeaking,
        isDimmed = v2 or v1,
        showStatusAnimation = v2,
    }
end

local function toCards(a1, a2)
    -- Line: 58
    -- upvalues: getLocalUserId (val), toCard (val), FriendsCallingParticipantStatus (val)
    -- types: a2: table
    local v1
    local v2 = getLocalUserId()
    local v3 = {}
    local v4 = {}
    local participants = a1.participants
    local v5 = nil
    local v6 = nil
    local v7, v8 = a1, a2

    for i, j in participants, v5, v6 do
        if j.userId ~= v2 then
            v1 = toCard(v7, j, v8)

            if not (j.status == FriendsCallingParticipantStatus.Ringing) then
                table.insert(v4, v1)
            else
                table.insert(v3, v1)
            end
        end
    end

    for k, n in v4 do
        table.insert(v3, n)
    end

    return v3
end

local function getSelfParticipant(a1) -- Line: 78; upvalues: getLocalUserId (val)
    local v1 = getLocalUserId()

    for i, j in a1.participants do
        if j.userId == v1 then
            return j
        end
    end

    return nil
end

return function(a1)
    -- Line: 88
    -- upvalues: GetFriendsCallingStore (val), useSignalState (val), Cryo (val), React (val), UserProfileStore (val)
    -- upvalues: Signals (val), FriendsCallingPhase (val), Logger (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val), toCards (val)
    -- upvalues: getLocalUserId (val)
    local v1
    local u3 = GetFriendsCallingStore(false)
    local u6 = useSignalState(u3.getIsExpanded)
    local u12 = Cryo.List.map(
        a1.participants,
        function(a1) -- Line: 91
            return (tostring(a1.userId))
        end
    )
    local v2 = {(table.concat(u12, ","))}
    local v3 = useSignalState(
        (React.useMemo(
            function() -- Line: 96; upvalues: UserProfileStore (upval), u12 (val), Signals (upval)
                local u5 = UserProfileStore.get().fetchNamesByUserIds(u12)
                return Signals.createComputed(function(a1) -- Line: 98; upvalues: u5 (val)
                    local v1 = {}

                    for i, j in u5(a1).data do
                        v1[j.userId] = (j.names.getCombinedName(a1))
                    end

                    return v1
                end)
            end,
            v2
        ))
    )
    local u30 = a1.phase == FriendsCallingPhase.Active
    local v4, v5 = React.useState(function() -- Line: 108; upvalues: u30 (val)
        if u30 then
            return (os.clock())
        end

        return nil
    end)

    if u30 and v4 == nil then
        v5(os.clock())
    end

    local u44 = if not u30 then nil else v4
    local callId = a1.callId
    local Name = a1.phase.Name
    local v6 = {callId, u44, Name}

    React.useEffect(
        function() -- Line: 118; upvalues: Logger (upval), callId (val), Name (val), u44 (val)
            Logger:debug("{} - pip applied: callId={}, phase={}, connectedAt={}", script.Name, callId, Name, (tostring(u44)))
        end,
        v6
    )

    local expand = u3.expand
    local collapse = u3.collapse

    if FFlagFriendsCallingDebugTraceLua then
        v1 = {callId, u6}
        React.useEffect(
            function()
                -- Line: 130
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val), u6 (val)
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.PipExpandedChanged,
                    FriendsCallingTelemetryEventType.CheckPoint,
                    callId,
                    {isExpanded = u6}
                )
            end,
            v1
        )

        v1 = {callId, u44}
        React.useEffect(
            function()
                -- Line: 141
                -- upvalues: u44 (val), logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val)
                if u44 == nil then
                    return
                end

                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallPip,
                    FriendsCallingTelemetryEvent.PipConnected,
                    FriendsCallingTelemetryEventType.CheckPoint,
                    callId,
                    {connectedAt = u44}
                )
            end,
            v1
        )

        local useCallback = React.useCallback
        v1 = {callId, u3.expand}
        expand = useCallback(
            function()
                -- Line: 155
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val), u3 (val)
                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserExpandPip, FriendsCallingTelemetryEventType.UserAction, callId)
                u3.expand()
            end,
            v1
        )
        local useCallback_2 = React.useCallback
        v1 = {callId, u3.collapse}
        collapse = useCallback_2(
            function()
                -- Line: 164
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val), u3 (val)
                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserCollapsePip, FriendsCallingTelemetryEventType.UserAction, callId)
                u3.collapse()
            end,
            v1
        )
    end

    v6 = {
        isExpanded = u6,
        onExpand = expand,
        onCollapse = collapse,
        connectedAt = u44,
        isRinging = a1.phase == FriendsCallingPhase.Ringing,
        participants = toCards(a1, v3),
    }
    v1 = getLocalUserId()

    for i, j in a1.participants do
        if j.userId == v1 then
            v6.selfParticipant = j
            return v6
        end
    end

    v6.selfParticipant = nil

    return v6
end