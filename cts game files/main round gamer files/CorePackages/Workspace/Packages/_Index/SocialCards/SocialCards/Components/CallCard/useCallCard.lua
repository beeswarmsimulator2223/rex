-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.useCallCard
-- Decompile time: 11.80 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local CallCardStatus = require(script.Parent.CallCardStatus)
local getCallCard = require(script.Parent.getCallCard)

require(script.Parent.mapCallCard)

local parseCallCard = require(script.Parent.parseCallCard)
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(Parent.FriendsCalling.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local useSignalState = SignalsReact.useSignalState
local u63 = {
    [CallCardStatus.Answered] = true,
    [CallCardStatus.Declined] = true,
    [CallCardStatus.Cancelled] = true,
    [CallCardStatus.Missed] = true,
}
local FriendsCallingPhase = Enum.FriendsCallingPhase
local u73 = {}
u73[FriendsCallingPhase.Ringing] = CallCardStatus.Ringing
u73[FriendsCallingPhase.Active] = CallCardStatus.Ongoing
u73[FriendsCallingPhase.Ended] = CallCardStatus.Ended

local function sameSnapshot(a1, a2) -- Line: 51; types: a1: table?, a2: table?
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.callId == a2.callId then
            v1 = false

            if a1.status == a2.status then
                v1 = false

                if a1.otherCallId == a2.otherCallId then
                    v1 = a1.initiatorUserId == a2.initiatorUserId
                end
            end
        end

        return v1
    end

    return a1 == a2
end

return function(a1)
    -- Line: 62
    -- upvalues: React (val), Signals (val), GetFriendsCallingStore (val), u73 (val), sameSnapshot (val)
    -- upvalues: useSignalState (val), u63 (val), getCallCard (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val), parseCallCard (val)
    -- upvalues: RealtimeDelivery (val)
    local v1, v2, v3, v4
    local callId = a1.callId
    local v5, u6 = React.useState(nil)
    local u10 = React.useRef(0)
    local u14 = React.useRef(nil)
    local u23 = React.useRef(if v5 == nil then a1 else if v5.callId ~= callId then a1 else v5)
    u23.current = v4
    local v6 = {callId}
    local u31 = React.useMemo(
        function()
            -- Line: 72
            -- upvalues: Signals (upval), GetFriendsCallingStore (upval), callId (val), u73 (upval)
            -- upvalues: sameSnapshot (upval)
            return Signals.createComputed(
                function(a1) -- Line: 73; upvalues: GetFriendsCallingStore (upval), callId (upval), u73 (upval)
                    local v1 = nil
                    local callId_2 = nil

                    for i, j in GetFriendsCallingStore(a1).getCalls(a1) do
                        if j.callId == callId then
                            v1 = j
                        elseif j.callId ~= "" and callId_2 == nil then
                            callId_2 = j.callId
                        end
                    end

                    return {
                        callId = callId,
                        status = if v1 == nil then nil else u73[v1.phase],
                        otherCallId = callId_2,
                        initiatorUserId = if v1 == nil then nil else v1.initiatorUserId,
                    }
                end,
                sameSnapshot
            )
        end,
        v6
    )
    local v7 = useSignalState(u31)
    v6 = if v7.callId ~= callId then nil else v7
    local status = if v6 == nil then nil else v6.status
    local v8 = {callId, u31, a1}
    local u65 = React.useCallback(
        function()
            -- Line: 95
            -- upvalues: u31 (val), u63 (upval), u23 (val), u10 (val), getCallCard (upval), callId (val)
            -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), parseCallCard (upval), a1 (val), u6 (val)
            if u31(false).status == nil and not u63[u23.current.status] then
                local v1 = u10
                v1.current = v1.current + 1
                local current = u10.current

                getCallCard(
                    callId,
                    function(a1_2)
                        -- Line: 101
                        -- upvalues: current (val), u10 (upval), FFlagFriendsCallingDebugTraceLua (upval)
                        -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                        -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                        -- upvalues: callId (upval), parseCallCard (upval), a1 (upval), u6 (upval)
                        if current ~= u10.current then
                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.CallCardRefreshStale, FriendsCallingTelemetryEventType.CheckPoint, callId)
                            end

                            return
                        end

                        local v1 = parseCallCard.applyCallCardRefresh(a1, a1_2)

                        if FFlagFriendsCallingDebugTraceLua then
                            logFriendsCallingTelemetry(
                                FriendsCallingTelemetrySurface.CallCard,
                                FriendsCallingTelemetryEvent.CallCardRefreshed,
                                FriendsCallingTelemetryEventType.CheckPoint,
                                callId,
                                {status = v1.status}
                            )
                        end

                        u6(v1)
                    end
                )
            end
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 129; upvalues: u10 (val)
            return function() -- Line: 130; upvalues: u10 (upval)
                local v1 = u10
                v1.current = v1.current + 1
            end
        end,
        {}
    )

    local v9 = {callId, status, u65}
    React.useEffect(
        function() -- Line: 135; upvalues: status (val), callId (val), u14 (val), u65 (val)
            local v1 = if status == nil then nil else callId

            if u14.current == callId and v1 == nil then
                u65()
            end

            u14.current = v1
        end,
        v9
    )

    local v10 = {callId, u65}
    RealtimeDelivery.useRealtimeNamespace(
        "CallV2",
        function(a1) -- Line: 145; upvalues: callId (val), u65 (val); types: a1: table
            if typeof(a1) ~= "table" then
                return
            end

            for i, v in ipairs(a1) do
                if typeof(v) == "table"
                    and v.type == "CallCardUpdated"
                    and v.callId == callId then
                    u65()
                    return
                end
            end
        end,
        v10
    )

    v10 = {u65}
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "CallV2",
        function(a1, a2) -- Line: 157; upvalues: u65 (val)
            if a1 == Enum.ConnectionState.Connected and a2 then
                u65()
            end
        end,
        v10
    )

    local otherCallId = if v6 == nil then nil else v6.otherCallId
    local initiatorUserId = if v6 == nil then nil else v6.initiatorUserId
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local isInitiator = if initiatorUserId == nil then
        v4.isInitiator
    else
        if initiatorUserId == 0 then
            v4.isInitiator
        else
            if LocalPlayer == nil then v4.isInitiator else LocalPlayer.UserId == initiatorUserId

    if status ~= nil then
        v1 = {
            callId = v4.callId,
            isInitiator = isInitiator,
            status = status,
            enableJoin = v4.enableJoin,
        }
        v2 = otherCallId
        v3 = true
        local v11 = if not FFlagFriendsCallingDebugTraceLua then nil else status

        if FFlagFriendsCallingDebugTraceLua then
            return v1, v2, v3, v11, "live"
        end

        return v1, v2, v3, v11, nil
    end

    local v12 = v4
    v1 = otherCallId
    v2 = false
    v3 = nil

    if not FFlagFriendsCallingDebugTraceLua then
        return v12, v1, v2, v3, nil
    end

    if v5 ~= nil and v5.callId == callId then
        return v12, v1, v2, v3, "refresh"
    end

    return v12, v1, v2, v3, "message"
end