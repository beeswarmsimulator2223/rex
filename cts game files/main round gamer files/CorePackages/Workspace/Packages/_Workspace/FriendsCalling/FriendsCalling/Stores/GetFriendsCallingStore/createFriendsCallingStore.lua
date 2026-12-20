-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetFriendsCallingStore.createFriendsCallingStore
-- Decompile time: 41.85 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Signals = require(Parent.Signals)
local FFlagFriendsCallingCallEndedSnackbar = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local Logger = require(FriendsCalling.Logger)
local isRingingForSomeoneElse = require(FriendsCalling.Utils.isRingingForSomeoneElse)
local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase
local u43 = {[FriendsCallingEndReason.Failed] = true, [FriendsCallingEndReason.RemoteHangup] = true}
local u48 = {Phase = true, EndReason = true, IsDeafened = true, ConversationId = true}

local function traceValue(a1) -- Line: 43
    if typeof(a1) == "EnumItem" then
        return a1.Name
    end

    if typeof(a1) == "table" then
        local Name = a1.Name

        if typeof(Name) == "string" then
            return Name
        end
    end

    return (tostring(a1))
end

local function callIdOf(a1) -- Line: 56; types: a1: table
    local CallId = a1.CallId

    if typeof(CallId) == "string" then
        return CallId
    end

    return ""
end

local function participantCount(a1) -- Line: 61; types: a1: table
    local v1 = 0

    for i, j in a1:GetChildren() do
        if j.ClassName == "FriendsCallingParticipant" then
            v1 = v1 + 1
        end
    end

    return v1
end

local function readParticipant(a1) -- Line: 117
    return {
        userId = a1.UserId,
        status = a1.Status,
        leaveReason = a1.LeaveReason.Name,
        volume = a1.Volume,
        isLocalMuted = a1.IsLocalMuted,
        isSpeaking = a1.IsSpeaking,
        error = a1.Error.Name,
    }
end

local function readCall(a1) -- Line: 129
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j.ClassName == "FriendsCallingParticipant" then
            table.insert(
                v1,
                {
                    userId = j.UserId,
                    status = j.Status,
                    leaveReason = j.LeaveReason.Name,
                    volume = j.Volume,
                    isLocalMuted = j.IsLocalMuted,
                    isSpeaking = j.IsSpeaking,
                    error = j.Error.Name,
                }
            )
        end
    end

    return {
        callId = a1.CallId,
        phase = a1.Phase,
        initiatorUserId = a1.InitiatorUserId,
        endReason = a1.EndReason,
        volume = a1.Volume,
        isDeafened = a1.IsDeafened,
        conversationId = tostring(a1.ConversationId),
        participants = v1,
    }
end

local function isCurrentCandidate(a1)
    -- Line: 151
    -- upvalues: FriendsCallingPhase (val), isRingingForSomeoneElse (val)
    -- types: a1: table
    local v1 = false

    if a1.phase ~= FriendsCallingPhase.Ended then
        v1 = not isRingingForSomeoneElse(a1)
    end

    return v1
end

local function disconnectObservedCall(a1) -- Line: 155; types: a1: table
    for i, j in a1.connections do
        j:Disconnect()
    end

    for k, n in a1.participantConnections do
        n:Disconnect()
    end
end

return function(a1)
    -- Line: 166
    -- upvalues: Signals (val), FFlagFriendsCallingCallEndedSnackbar (val), readCall (val), FriendsCallingPhase (val)
    -- upvalues: isRingingForSomeoneElse (val), Logger (val), u43 (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val)
    -- upvalues: disconnectObservedCall (val), u48 (val)
    -- types: a1: userdata
    local u38, v1
    local v2, u5 = Signals.createSignal({})
    local u9, u10 = Signals.createSignal(nil)
    local v3, u15 = Signals.createSignal(true)
    local v4 = Signals.createComputed(function(a1) -- Line: 170; upvalues: u9 (val)
        local v1 = u9(a1)

        if v1 then
            return v1.callId
        end

        return nil
    end)
    local v5 = Signals.createComputed(function(a1) -- Line: 174; upvalues: u9 (val)
        return u9(a1) ~= nil
    end)
    local u24 = {}
    local u25 = 0
    local u26 = nil

    if not FFlagFriendsCallingCallEndedSnackbar then
        function v1(a1) -- Line: 185
            return nil
        end

        function u38(a1) -- Line: 188
        end
    else
        local v6, v7 = Signals.createSignal(nil)
        v1 = v6
        u38 = v7
    end

    local function publish()
        -- Line: 195
        -- upvalues: u24 (val), readCall (upval), FriendsCallingPhase (upval), isRingingForSomeoneElse (upval)
        -- upvalues: u26 (ref), u5 (val), u10 (val), u15 (val), Logger (upval)
        local v1, v2
        local v3 = table.clone(u24)

        table.sort(
            v3,
            function(a1, a2) -- Line: 197
                return a1.arrivalOrder < a2.arrivalOrder
            end
        )

        local v4 = {}
        local v5 = nil
        local v6 = nil
        local v7 = nil
        local v8 = nil

        for i, j in v3, v7, v8 do
            v2 = readCall(j.instance)
            table.insert(v4, v2)

            if v5 == nil then
                v1 = false

                if v2.phase ~= FriendsCallingPhase.Ended then
                    v1 = not isRingingForSomeoneElse(v2)
                end

                if v1 then
                    v5 = v2
                    v6 = j
                end
            end
        end

        local v9 = u26
        u26 = v6

        u5(v4)
        u10(v5)

        if v9 ~= nil and v9 ~= v6 then
            u15(true)
        end

        Logger:debug("{} - published: calls={}, hasCall={}, callId={}, phase={}, endReason={}, participants={}", script.Name, #v4, tostring(v5 ~= nil), v5 and v5.callId or "", if not v5 then "" else v5.phase.Name, if not v5 then "" else v5.endReason.Name, if not v5 then 0 else #v5.participants)
    end

    local function unobserveCall(a1)
        -- Line: 231
        -- upvalues: u24 (val), FFlagFriendsCallingCallEndedSnackbar (upval), FriendsCallingPhase (upval), u43 (upval)
        -- upvalues: Logger (upval), FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
        -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
        -- upvalues: FriendsCallingTelemetryEventType (upval), disconnectObservedCall (upval), u38 (ref), publish (val)
        local CallId, CallUnobserved, CheckPoint, EndReason, EndReason_2, FriendsCallingStore, Name_3, Name_4, Name_5,
            Name_6, Phase_2, v1, v2

        for i, j in u24 do
            if j.instance == a1 then
                EndReason = nil

                if FFlagFriendsCallingCallEndedSnackbar
                    and a1.Phase == FriendsCallingPhase.Ended
                    and u43[a1.EndReason] then
                    EndReason = a1.EndReason
                end

                Logger:debug("{} - unobserveCall: callId={}, phase={}", script.Name, a1.CallId or "", a1.Phase.Name)

                if FFlagFriendsCallingDebugTraceLua then
                    v2 = logFriendsCallingTelemetry
                    FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                    CallUnobserved = FriendsCallingTelemetryEvent.CallUnobserved
                    CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                    CallId = a1.CallId
                    v1 = {}
                    Phase_2 = a1.Phase

                    if typeof(Phase_2) == "EnumItem" then
                        Name_3 = Phase_2.Name
                    elseif typeof(Phase_2) ~= "table" then
                        Name_3 = tostring(Phase_2)
                    else
                        Name_4 = Phase_2.Name
                        Name_3 = if typeof(Name_4) ~= "string" then tostring(Phase_2) else Name_4
                    end

                    v1.phase = Name_3
                    EndReason_2 = a1.EndReason

                    if typeof(EndReason_2) == "EnumItem" then
                        Name_5 = EndReason_2.Name
                    elseif typeof(EndReason_2) ~= "table" then
                        Name_5 = tostring(EndReason_2)
                    else
                        Name_6 = EndReason_2.Name
                        Name_5 = if typeof(Name_6) ~= "string" then tostring(EndReason_2) else Name_6
                    end

                    v1.endReason = Name_5
                    v2(FriendsCallingStore, CallUnobserved, CheckPoint, if typeof(CallId) ~= "string" then "" else CallId, v1)
                end

                disconnectObservedCall(j)
                table.remove(u24, i)

                if EndReason ~= nil then
                    u38(EndReason)
                end

                publish()

                return
            end
        end
    end

    local function observeCall(a1)
        -- Line: 270
        -- upvalues: u24 (val), Logger (upval), FFlagFriendsCallingDebugTraceLua (upval)
        -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
        -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), u25 (ref)
        -- upvalues: publish (val), u48 (upval)
        for i, j in u24 do
            if j.instance == a1 then
                return
            end
        end

        Logger:debug("{} - observeCall: callId={}, phase={}", script.Name, a1.CallId or "", a1.Phase.Name)

        if FFlagFriendsCallingDebugTraceLua then
            local Name_3, Name_5
            local v1 = logFriendsCallingTelemetry
            local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
            local CallObserved = FriendsCallingTelemetryEvent.CallObserved
            local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
            local CallId = a1.CallId
            local v2 = {}
            local Phase_2 = a1.Phase

            if typeof(Phase_2) == "EnumItem" then
                Name_3 = Phase_2.Name
            elseif typeof(Phase_2) ~= "table" then
                Name_3 = tostring(Phase_2)
            else
                local Name_4 = Phase_2.Name
                Name_3 = if typeof(Name_4) ~= "string" then tostring(Phase_2) else Name_4
            end

            v2.phase = Name_3
            local EndReason = a1.EndReason

            if typeof(EndReason) == "EnumItem" then
                Name_5 = EndReason.Name
            elseif typeof(EndReason) ~= "table" then
                Name_5 = tostring(EndReason)
            else
                local Name_6 = EndReason.Name
                Name_5 = if typeof(Name_6) ~= "string" then tostring(EndReason) else Name_6
            end

            v2.endReason = Name_5
            v1(FriendsCallingStore, CallObserved, CheckPoint, if typeof(CallId) ~= "string" then "" else CallId, v2)
        end

        u25 = u25 + 1
        local u111 = {instance = a1, arrivalOrder = u25}
        u111.connections = {}
        u111.participantConnections = {}

        table.insert(u24, u111)

        local function observeParticipant(a1_2)
            -- Line: 299
            -- upvalues: u111 (val), Logger (upval), a1 (val), FFlagFriendsCallingDebugTraceLua (upval)
            -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
            -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), publish (upval)
            if a1_2.ClassName == "FriendsCallingParticipant"
                and not u111.participantConnections[a1_2] then
                u111.participantConnections[a1_2] = (a1_2.Changed:Connect(function(a1_3)
                    -- Line: 301
                    -- upvalues: Logger (upval), a1_2 (val), a1 (upval), FFlagFriendsCallingDebugTraceLua (upval)
                    -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                    -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                    -- upvalues: publish (upval)
                    -- types: a1_3: string
                    Logger:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, a1_3, a1_2.UserId, a1.CallId or "")

                    if FFlagFriendsCallingDebugTraceLua then
                        if a1_3 == "Status"
                            or a1_3 == "IsLocalMuted"
                            or a1_3 == "LeaveReason"
                            or a1_3 == "Error" then
                            local Name_2
                            local v1 = logFriendsCallingTelemetry
                            local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                            local ParticipantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
                            local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                            local CallId_2 = a1.CallId
                            local v2 = {property = a1_3}
                            local v3 = a1_2[a1_3]

                            if typeof(v3) == "EnumItem" then
                                Name_2 = v3.Name
                            elseif typeof(v3) ~= "table" then
                                Name_2 = tostring(v3)
                            else
                                local Name_3 = v3.Name
                                Name_2 = if typeof(Name_3) ~= "string" then tostring(v3) else Name_3
                            end

                            v2.value = Name_2
                            v1(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, if typeof(CallId_2) ~= "string" then "" else CallId_2, v2)
                        end
                    end

                    publish()
                end))
            end
        end

        local function unobserveParticipant(a1) -- Line: 334; upvalues: u111 (val)
            local v1 = u111.participantConnections[a1]

            if v1 then
                v1:Disconnect()

                u111.participantConnections[a1] = nil
            end
        end

        table.insert(
            u111.connections,
            (a1.Changed:Connect(function(a1_2)
                -- Line: 344
                -- upvalues: Logger (upval), a1 (val), FFlagFriendsCallingDebugTraceLua (upval), u48 (upval)
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: publish (upval)
                -- types: a1_2: string
                Logger:debug("{} - call.Changed: property {}, callId={}, phase={}", script.Name, a1_2, a1.CallId or "", a1.Phase.Name)

                if FFlagFriendsCallingDebugTraceLua and u48[a1_2] then
                    local Name_3
                    local v1 = logFriendsCallingTelemetry
                    local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                    local CallPropertyChanged = FriendsCallingTelemetryEvent.CallPropertyChanged
                    local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                    local CallId = a1.CallId
                    local v2 = {property = a1_2}
                    local v3 = a1[a1_2]

                    if typeof(v3) == "EnumItem" then
                        Name_3 = v3.Name
                    elseif typeof(v3) ~= "table" then
                        Name_3 = tostring(v3)
                    else
                        local Name_4 = v3.Name
                        Name_3 = if typeof(Name_4) ~= "string" then tostring(v3) else Name_4
                    end

                    v2.value = Name_3
                    v1(FriendsCallingStore, CallPropertyChanged, CheckPoint, if typeof(CallId) ~= "string" then "" else CallId, v2)
                end

                publish()
            end))
        )

        table.insert(
            u111.connections,
            (a1.ChildAdded:Connect(function(a1_2)
                -- Line: 369
                -- upvalues: Logger (upval), a1 (val), FFlagFriendsCallingDebugTraceLua (upval)
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), u111 (val)
                -- upvalues: publish (upval)
                if a1_2.ClassName == "FriendsCallingParticipant" then
                    Logger:debug("{} - call.ChildAdded: userId={}, callId={}", script.Name, a1_2.UserId, a1.CallId or "")

                    if FFlagFriendsCallingDebugTraceLua then
                        local Name_2
                        local v1 = logFriendsCallingTelemetry
                        local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                        local ParticipantAdded = FriendsCallingTelemetryEvent.ParticipantAdded
                        local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                        local CallId_2 = a1.CallId
                        local v2 = {}
                        local v3 = 0

                        for i, j in a1:GetChildren() do
                            if j.ClassName == "FriendsCallingParticipant" then
                                v3 = v3 + 1
                            end
                        end

                        v2.participantCount = v3
                        local Status = a1_2.Status

                        if typeof(Status) == "EnumItem" then
                            Name_2 = Status.Name
                        elseif typeof(Status) ~= "table" then
                            Name_2 = tostring(Status)
                        else
                            local Name_3 = Status.Name
                            Name_2 = if typeof(Name_3) ~= "string" then tostring(Status) else Name_3
                        end

                        v2.status = Name_2
                        v1(FriendsCallingStore, ParticipantAdded, CheckPoint, if typeof(CallId_2) ~= "string" then "" else CallId_2, v2)
                    end
                end

                if a1_2.ClassName == "FriendsCallingParticipant"
                    and not u111.participantConnections[a1_2] then
                    u111.participantConnections[a1_2] = (a1_2.Changed:Connect(function(a1_3)
                        -- Line: 301
                        -- upvalues: Logger (upval), a1_2 (val), a1 (upval), FFlagFriendsCallingDebugTraceLua (upval)
                        -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                        -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                        -- upvalues: publish (upval)
                        -- types: a1_3: string
                        Logger:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, a1_3, a1_2.UserId, a1.CallId or "")

                        if FFlagFriendsCallingDebugTraceLua then
                            if a1_3 == "Status"
                                or a1_3 == "IsLocalMuted"
                                or a1_3 == "LeaveReason"
                                or a1_3 == "Error" then
                                local Name_2
                                local v1 = logFriendsCallingTelemetry
                                local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                                local ParticipantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
                                local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                                local CallId_2 = a1.CallId
                                local v2 = {property = a1_3}
                                local v3 = a1_2[a1_3]

                                if typeof(v3) == "EnumItem" then
                                    Name_2 = v3.Name
                                elseif typeof(v3) ~= "table" then
                                    Name_2 = tostring(v3)
                                else
                                    local Name_3 = v3.Name
                                    Name_2 = if typeof(Name_3) ~= "string" then
                                        tostring(v3)
                                    else
                                        Name_3
                                end

                                v2.value = Name_2
                                v1(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, if typeof(CallId_2) ~= "string" then "" else CallId_2, v2)
                            end
                        end

                        publish()
                    end))
                end

                publish()
            end))
        )

        table.insert(
            u111.connections,
            (a1.ChildRemoved:Connect(function(a1_2)
                -- Line: 396
                -- upvalues: Logger (upval), a1 (val), FFlagFriendsCallingDebugTraceLua (upval)
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), u111 (val)
                -- upvalues: publish (upval)
                local v1

                if a1_2.ClassName == "FriendsCallingParticipant" then
                    Logger:debug("{} - call.ChildRemoved: userId={}, callId={}", script.Name, a1_2.UserId, a1.CallId or "")

                    if FFlagFriendsCallingDebugTraceLua then
                        local Name_2
                        v1 = logFriendsCallingTelemetry
                        local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                        local ParticipantRemoved = FriendsCallingTelemetryEvent.ParticipantRemoved
                        local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                        local CallId_2 = a1.CallId
                        local v2 = {}
                        local v3 = 0

                        for i, j in a1:GetChildren() do
                            if j.ClassName == "FriendsCallingParticipant" then
                                v3 = v3 + 1
                            end
                        end

                        v2.participantCount = v3
                        local Status = a1_2.Status

                        if typeof(Status) == "EnumItem" then
                            Name_2 = Status.Name
                        elseif typeof(Status) ~= "table" then
                            Name_2 = tostring(Status)
                        else
                            local Name_3 = Status.Name
                            Name_2 = if typeof(Name_3) ~= "string" then tostring(Status) else Name_3
                        end

                        v2.status = Name_2
                        v1(FriendsCallingStore, ParticipantRemoved, CheckPoint, if typeof(CallId_2) ~= "string" then "" else CallId_2, v2)
                    end
                end

                v1 = u111.participantConnections[a1_2]

                if v1 then
                    v1:Disconnect()

                    u111.participantConnections[a1_2] = nil
                end

                publish()
            end))
        )

        for k, n in a1:GetChildren() do
            if n.ClassName == "FriendsCallingParticipant" and not u111.participantConnections[n] then
                u111.participantConnections[n] = (n.Changed:Connect(function(a1_2)
                    -- Line: 301
                    -- upvalues: Logger (upval), n (val), a1 (val), FFlagFriendsCallingDebugTraceLua (upval)
                    -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                    -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                    -- upvalues: publish (upval)
                    -- types: a1_2: string
                    Logger:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, a1_2, n.UserId, a1.CallId or "")

                    if FFlagFriendsCallingDebugTraceLua then
                        if a1_2 == "Status"
                            or a1_2 == "IsLocalMuted"
                            or a1_2 == "LeaveReason"
                            or a1_2 == "Error" then
                            local Name_2
                            local v1 = logFriendsCallingTelemetry
                            local FriendsCallingStore = FriendsCallingTelemetrySurface.FriendsCallingStore
                            local ParticipantPropertyChanged = FriendsCallingTelemetryEvent.ParticipantPropertyChanged
                            local CheckPoint = FriendsCallingTelemetryEventType.CheckPoint
                            local CallId_2 = a1.CallId
                            local v2 = {property = a1_2}
                            local v3 = n[a1_2]

                            if typeof(v3) == "EnumItem" then
                                Name_2 = v3.Name
                            elseif typeof(v3) ~= "table" then
                                Name_2 = tostring(v3)
                            else
                                local Name_3 = v3.Name
                                Name_2 = if typeof(Name_3) ~= "string" then tostring(v3) else Name_3
                            end

                            v2.value = Name_2
                            v1(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, if typeof(CallId_2) ~= "string" then "" else CallId_2, v2)
                        end
                    end

                    publish()
                end))
            end
        end

        publish()
    end

    Logger:debug("{} - created: watching {} for FriendsCallingInstance", script.Name, a1.ClassName)

    local u63 = a1.ChildAdded:Connect(function(a1) -- Line: 429; upvalues: observeCall (val)
        if a1.ClassName == "FriendsCallingInstance" then
            observeCall(a1)
        end
    end)
    local u68 = a1.ChildRemoved:Connect(function(a1) -- Line: 434; upvalues: unobserveCall (val)
        if a1.ClassName == "FriendsCallingInstance" then
            unobserveCall(a1)
        end
    end)

    for i, j in a1:GetChildren() do
        if j.ClassName == "FriendsCallingInstance" then
            observeCall(j)
        end
    end

    return {
        getCalls = v2,
        getCall = u9,
        getCallId = v4,
        getHasCall = v5,
        getCallEndedReason = v1,
        getIsExpanded = v3,
        expand = function() -- Line: 466; upvalues: u15 (val)
            u15(true)
        end,
        collapse = function() -- Line: 470; upvalues: u15 (val)
            u15(false)
        end,
        clearCallEndedReason = function() -- Line: 191; upvalues: u38 (ref)
            u38(nil)
        end,
        cleanup = function()
            -- Line: 446
            -- upvalues: Logger (upval), u63 (val), u68 (val), u24 (val), disconnectObservedCall (upval), u26 (ref)
            -- upvalues: u5 (val), u10 (val), u15 (val), FFlagFriendsCallingCallEndedSnackbar (upval), u38 (ref)
            Logger:debug("{} - store cleanup", script.Name)
            u63:Disconnect()
            u68:Disconnect()

            for i, j in u24 do
                disconnectObservedCall(j)
            end

            table.clear(u24)

            local v1 = u26 ~= nil
            u26 = nil

            u5({})
            u10(nil)

            if v1 then
                u15(true)
            end

            if FFlagFriendsCallingCallEndedSnackbar then
                u38(nil)
            end
        end,
    }
end