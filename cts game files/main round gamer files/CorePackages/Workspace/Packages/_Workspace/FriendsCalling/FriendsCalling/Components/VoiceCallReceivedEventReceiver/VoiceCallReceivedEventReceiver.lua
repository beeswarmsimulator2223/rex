-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.VoiceCallReceivedEventReceiver.VoiceCallReceivedEventReceiver
-- Decompile time: 46.50 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local CallToastUpdate = require(FriendsCalling.Enums.CallToastUpdate)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local Logger = require(FriendsCalling.Logger)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingPhase = Enum.FriendsCallingPhase
local u54 = {Missed = CallToastUpdate.ShowMissed, Canceled = CallToastUpdate.ShowMissed}

local function getToastUpdateForCall(a1)
    -- Line: 52
    -- upvalues: FriendsCallingPhase (val), FriendsCallingEndReason (val), u54 (val), CallToastUpdate (val)
    -- types: a1: table
    if a1.Phase == FriendsCallingPhase.Ended
        and a1.EndReason ~= FriendsCallingEndReason.None then
        return u54[a1.EndReason.Name] or CallToastUpdate.Dismiss
    end

    if a1.Phase == FriendsCallingPhase.Active then
        return CallToastUpdate.Dismiss
    end

    return CallToastUpdate.Keep
end

local function findCallById(a1, a2) -- Line: 62; types: a1: table, a2: string
    for i, j in a1 do
        if j.ClassName == "FriendsCallingInstance" and j.CallId == a2 then
            return j
        end
    end

    return nil
end

local function readCallPayload(a1)
    -- Line: 73
    -- upvalues: HttpService (val), logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val)
    -- types: a1: string
    local success, err = pcall(function() -- Line: 74; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1).callData
    end)

    if success and typeof(err) == "string" then
        local success_2, err_2 = pcall(function() -- Line: 89; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err).callId
        end)

        if not success_2 then
            logFriendsCallingTelemetry(
                FriendsCallingTelemetrySurface.Toast,
                FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
                FriendsCallingTelemetryEventType.Error,
                nil,
                {error = tostring(err_2)}
            )
            return nil, nil
        end

        if typeof(err_2) == "string" then
            return err_2, err
        end

        logFriendsCallingTelemetry(
            FriendsCallingTelemetrySurface.Toast,
            FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
            FriendsCallingTelemetryEventType.Error,
            nil,
            {error = "missing callId"}
        )

        return nil, err
    end

    logFriendsCallingTelemetry(
        FriendsCallingTelemetrySurface.Toast,
        FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
        FriendsCallingTelemetryEventType.Error,
        nil,
        {error = if not success then tostring(err) else "missing callData"}
    )

    return nil, nil
end

local function applyToastUpdate(a1, a2)
    -- Line: 119
    -- upvalues: CallToastUpdate (val), default (val)
    -- types: a1: string
    if a2 == CallToastUpdate.ShowMissed then
        default:updateNotification(a1, "missed")
        return
    end

    if a2 == CallToastUpdate.Dismiss then
        default:dismissNotification(a1)
    end
end

return function(a1)
    -- Line: 130
    -- upvalues: React (val), CallToastUpdate (val), Logger (val), default (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val), NotificationTypeEnum (val)
    -- upvalues: readCallPayload (val), HttpService (val), FriendsCallingPhase (val), FriendsCallingEndReason (val)
    -- upvalues: u54 (val), LifecycleEvents (val)
    -- types: a1: table
    local friendsCallingService = a1.friendsCallingService

    if not friendsCallingService then
        friendsCallingService = game:GetService("FriendsCallingService")
    end

    local u10 = React.useRef({})

    local function stopFollowingToast(a1) -- Line: 135; upvalues: u10 (val); types: a1: string
        for i, j in u10.current do
            if j == a1 then
                u10.current[i] = nil
                return
            end
        end
    end

    local function findFollowedCallId(a1) -- Line: 144; upvalues: u10 (val); types: a1: string
        for i, j in u10.current do
            if j == a1 then
                return i
            end
        end

        return nil
    end

    local function updateToast(a1, a2)
        -- Line: 153
        -- upvalues: u10 (val), CallToastUpdate (upval), Logger (upval), default (upval)
        -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
        -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
        -- upvalues: FriendsCallingTelemetryEventType (upval)
        -- types: a1: string
        local v1 = u10.current[a1]

        if v1 ~= nil and a2 ~= CallToastUpdate.Keep then
            u10.current[a1] = nil
            Logger:debug("{} - toast {}: notificationId={}, callId={}", script.Name, a2, v1, a1)

            if a2 == CallToastUpdate.ShowMissed then
                default:updateNotification(v1, "missed")
            elseif a2 == CallToastUpdate.Dismiss then
                default:dismissNotification(v1)
            end

            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.Toast,
                    FriendsCallingTelemetryEvent.ToastUpdated,
                    FriendsCallingTelemetryEventType.CheckPoint,
                    a1,
                    {update = a2}
                )
            end
        end
    end

    local v1 = {friendsCallingService}

    React.useEffect(
        function()
            -- Line: 174
            -- upvalues: default (upval), NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLua (upval)
            -- upvalues: readCallPayload (upval), u10 (val), HttpService (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), friendsCallingService (val), Logger (upval)
            -- upvalues: FriendsCallingPhase (upval), FriendsCallingEndReason (upval), u54 (upval)
            -- upvalues: CallToastUpdate (upval)
            local u4 = default:listenToDisplayNotification(function(a1)
                -- Line: 175
                -- upvalues: NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLua (upval)
                -- upvalues: readCallPayload (upval), u10 (upval), HttpService (upval)
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: friendsCallingService (upval), Logger (upval), FriendsCallingPhase (upval)
                -- upvalues: FriendsCallingEndReason (upval), u54 (upval), CallToastUpdate (upval), default (upval)
                if a1 ~= nil and a1.notificationType == NotificationTypeEnum.VoiceCallReceived then
                    local Dismiss, callData, callId, notificationId_4, v1, v2

                    if not FFlagFriendsCallingDebugTraceLua then
                        callData = HttpService:JSONDecode(a1.lifecycleData).callData
                        callId = HttpService:JSONDecode(callData).callId
                        v1 = false

                        if a1.content ~= nil then
                            v1 = a1.content.currentState == "missed"
                        end

                        if v1 then
                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(
                                    FriendsCallingTelemetrySurface.Toast,
                                    FriendsCallingTelemetryEvent.IncomingToast,
                                    FriendsCallingTelemetryEventType.CheckPoint,
                                    callId,
                                    {branch = "showingMissed"}
                                )
                            end

                            for k, n in u10.current do
                                if n == a1.notificationId then
                                    u10.current[k] = nil
                                    return
                                end
                            end

                            return
                        end

                        for i, j in (friendsCallingService:GetChildren()) do
                            if j.ClassName == "FriendsCallingInstance" and j.CallId == callId then
                                v2 = j
                                Logger:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, a1.notificationId, callId, if not v2 then "<no instance>" else v2.Phase.Name, if not v2 then "" else v2.EndReason.Name)

                                Dismiss = if not v2 then
                                    CallToastUpdate.Keep
                                else
                                    if v2.Phase ~= FriendsCallingPhase.Ended then
                                        if v2.Phase ~= FriendsCallingPhase.Active then
                                            CallToastUpdate.Keep
                                        else
                                            CallToastUpdate.Dismiss
                                    else
                                        if v2.EndReason == FriendsCallingEndReason.None then
                                            if v2.Phase ~= FriendsCallingPhase.Active then
                                                CallToastUpdate.Keep
                                            else
                                                CallToastUpdate.Dismiss
                                        else
                                            u54[v2.EndReason.Name] or CallToastUpdate.Dismiss

                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(
                                        FriendsCallingTelemetrySurface.Toast,
                                        FriendsCallingTelemetryEvent.IncomingToast,
                                        FriendsCallingTelemetryEventType.CheckPoint,
                                        callId,
                                        {
                                            branch = if v2 ~= nil then Dismiss else "receiveCall",
                                            phase = if not v2 then "none" else v2.Phase.Name,
                                        }
                                    )
                                end

                                if Dismiss ~= CallToastUpdate.Keep then
                                    notificationId_4 = a1.notificationId

                                    if Dismiss == CallToastUpdate.ShowMissed then
                                        default:updateNotification(notificationId_4, "missed")
                                    elseif Dismiss == CallToastUpdate.Dismiss then
                                        default:dismissNotification(notificationId_4)
                                    end
                                else
                                    u10.current[callId] = a1.notificationId
                                end

                                if v2 == nil then
                                    friendsCallingService:ReceiveCall(callData)
                                end

                                return
                            end
                        end

                        v2 = nil
                        Logger:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, a1.notificationId, callId, if not v2 then "<no instance>" else v2.Phase.Name, if not v2 then "" else v2.EndReason.Name)

                        Dismiss = if not v2 then
                            CallToastUpdate.Keep
                        else
                            if v2.Phase ~= FriendsCallingPhase.Ended then
                                if v2.Phase ~= FriendsCallingPhase.Active then
                                    CallToastUpdate.Keep
                                else
                                    CallToastUpdate.Dismiss
                            else
                                if v2.EndReason == FriendsCallingEndReason.None then
                                    if v2.Phase ~= FriendsCallingPhase.Active then
                                        CallToastUpdate.Keep
                                    else
                                        CallToastUpdate.Dismiss
                                else
                                    u54[v2.EndReason.Name] or CallToastUpdate.Dismiss

                        if FFlagFriendsCallingDebugTraceLua then
                            logFriendsCallingTelemetry(
                                FriendsCallingTelemetrySurface.Toast,
                                FriendsCallingTelemetryEvent.IncomingToast,
                                FriendsCallingTelemetryEventType.CheckPoint,
                                callId,
                                {
                                    branch = if v2 ~= nil then Dismiss else "receiveCall",
                                    phase = if not v2 then "none" else v2.Phase.Name,
                                }
                            )
                        end

                        if Dismiss ~= CallToastUpdate.Keep then
                            notificationId_4 = a1.notificationId

                            if Dismiss == CallToastUpdate.ShowMissed then
                                default:updateNotification(notificationId_4, "missed")
                            elseif Dismiss == CallToastUpdate.Dismiss then
                                default:dismissNotification(notificationId_4)
                            end
                        else
                            u10.current[callId] = a1.notificationId
                        end

                        if v2 == nil then
                            friendsCallingService:ReceiveCall(callData)
                        end

                        return
                    end

                    v1, v2 = readCallPayload(a1.lifecycleData)

                    if v1 ~= nil and v2 ~= nil then
                        callId = v1
                        v1 = false

                        if a1.content ~= nil then
                            v1 = a1.content.currentState == "missed"
                        end

                        if v1 then
                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(
                                    FriendsCallingTelemetrySurface.Toast,
                                    FriendsCallingTelemetryEvent.IncomingToast,
                                    FriendsCallingTelemetryEventType.CheckPoint,
                                    callId,
                                    {branch = "showingMissed"}
                                )
                            end

                            for i6, i7 in u10.current do
                                if i7 == a1.notificationId then
                                    u10.current[i6] = nil
                                    return
                                end
                            end

                            return
                        end

                        for m, i5 in (friendsCallingService:GetChildren()) do
                            if i5.ClassName == "FriendsCallingInstance" and i5.CallId == callId then
                                v2 = i5
                                Logger:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, a1.notificationId, callId, if not v2 then "<no instance>" else v2.Phase.Name, if not v2 then "" else v2.EndReason.Name)

                                Dismiss = if not v2 then
                                    CallToastUpdate.Keep
                                else
                                    if v2.Phase ~= FriendsCallingPhase.Ended then
                                        if v2.Phase ~= FriendsCallingPhase.Active then
                                            CallToastUpdate.Keep
                                        else
                                            CallToastUpdate.Dismiss
                                    else
                                        if v2.EndReason == FriendsCallingEndReason.None then
                                            if v2.Phase ~= FriendsCallingPhase.Active then
                                                CallToastUpdate.Keep
                                            else
                                                CallToastUpdate.Dismiss
                                        else
                                            u54[v2.EndReason.Name] or CallToastUpdate.Dismiss

                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(
                                        FriendsCallingTelemetrySurface.Toast,
                                        FriendsCallingTelemetryEvent.IncomingToast,
                                        FriendsCallingTelemetryEventType.CheckPoint,
                                        callId,
                                        {
                                            branch = if v2 ~= nil then Dismiss else "receiveCall",
                                            phase = if not v2 then "none" else v2.Phase.Name,
                                        }
                                    )
                                end

                                if Dismiss ~= CallToastUpdate.Keep then
                                    notificationId_4 = a1.notificationId

                                    if Dismiss == CallToastUpdate.ShowMissed then
                                        default:updateNotification(notificationId_4, "missed")
                                    elseif Dismiss == CallToastUpdate.Dismiss then
                                        default:dismissNotification(notificationId_4)
                                    end
                                else
                                    u10.current[callId] = a1.notificationId
                                end

                                if v2 == nil then
                                    friendsCallingService:ReceiveCall(v2)
                                end

                                return
                            end
                        end

                        v2 = nil
                        Logger:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, a1.notificationId, callId, if not v2 then "<no instance>" else v2.Phase.Name, if not v2 then "" else v2.EndReason.Name)

                        Dismiss = if not v2 then
                            CallToastUpdate.Keep
                        else
                            if v2.Phase ~= FriendsCallingPhase.Ended then
                                if v2.Phase ~= FriendsCallingPhase.Active then
                                    CallToastUpdate.Keep
                                else
                                    CallToastUpdate.Dismiss
                            else
                                if v2.EndReason == FriendsCallingEndReason.None then
                                    if v2.Phase ~= FriendsCallingPhase.Active then
                                        CallToastUpdate.Keep
                                    else
                                        CallToastUpdate.Dismiss
                                else
                                    u54[v2.EndReason.Name] or CallToastUpdate.Dismiss

                        if FFlagFriendsCallingDebugTraceLua then
                            logFriendsCallingTelemetry(
                                FriendsCallingTelemetrySurface.Toast,
                                FriendsCallingTelemetryEvent.IncomingToast,
                                FriendsCallingTelemetryEventType.CheckPoint,
                                callId,
                                {
                                    branch = if v2 ~= nil then Dismiss else "receiveCall",
                                    phase = if not v2 then "none" else v2.Phase.Name,
                                }
                            )
                        end

                        if Dismiss ~= CallToastUpdate.Keep then
                            notificationId_4 = a1.notificationId

                            if Dismiss == CallToastUpdate.ShowMissed then
                                default:updateNotification(notificationId_4, "missed")
                            elseif Dismiss == CallToastUpdate.Dismiss then
                                default:dismissNotification(notificationId_4)
                            end
                        else
                            u10.current[callId] = a1.notificationId
                        end

                        if v2 == nil then
                            friendsCallingService:ReceiveCall(callData)
                        end

                        return
                    end

                    if a1.content ~= nil and a1.content.currentState == "missed" then
                        for i8, i9 in u10.current do
                            if i9 == a1.notificationId then
                                u10.current[i8] = nil
                                return
                            end
                        end
                    end
                end
            end)
            local u9 = default:listenToDismissNotification(function(a1)
                -- Line: 247
                -- upvalues: Logger (upval), FFlagFriendsCallingDebugTraceLua (upval), u10 (upval)
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                if a1 ~= nil then
                    Logger:debug("{} - toast dismissed: notificationId={}", script.Name, a1.notificationId)

                    if FFlagFriendsCallingDebugTraceLua then
                        local v1

                        for i, j in u10.current do
                            if j == a1.notificationId then
                                v1 = i

                                if v1 ~= nil then
                                    logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastDismissed, FriendsCallingTelemetryEventType.CheckPoint, v1)
                                end

                                for k, n in u10.current do
                                    if n == a1.notificationId then
                                        u10.current[k] = nil
                                        return
                                    end
                                end

                                return
                            end
                        end

                        v1 = nil

                        if v1 ~= nil then
                            logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastDismissed, FriendsCallingTelemetryEventType.CheckPoint, v1)
                        end
                    end

                    for m, i5 in u10.current do
                        if i5 == a1.notificationId then
                            u10.current[m] = nil
                            return
                        end
                    end
                end
            end)

            return function() -- Line: 266; upvalues: u4 (val), u9 (val)
                u4:Disconnect()
                u9:Disconnect()
            end
        end,
        v1
    )

    v1 = {friendsCallingService}
    React.useEffect(
        function()
            -- Line: 272
            -- upvalues: Logger (upval), u10 (val), updateToast (val), FriendsCallingPhase (upval)
            -- upvalues: FriendsCallingEndReason (upval), u54 (upval), CallToastUpdate (upval)
            -- upvalues: friendsCallingService (val)
            local u100 = {}
            local u103 = friendsCallingService.ChildAdded:Connect(function(a1)
                -- Line: 275
                -- upvalues: u100 (val), Logger (upval), u10 (upval), updateToast (upval), FriendsCallingPhase (upval)
                -- upvalues: FriendsCallingEndReason (upval), u54 (upval), CallToastUpdate (upval)
                -- types: a1: table
                if a1.ClassName == "FriendsCallingInstance" and u100[a1] == nil then
                    u100[a1] = (a1.Changed:Connect(function(a1_2)
                        -- Line: 279
                        -- upvalues: Logger (upval), a1 (val), u10 (upval), updateToast (upval)
                        -- upvalues: FriendsCallingPhase (upval), FriendsCallingEndReason (upval), u54 (upval)
                        -- upvalues: CallToastUpdate (upval)
                        -- types: a1_2: string
                        Logger:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, a1_2, a1.CallId, a1.Phase.Name, a1.EndReason.Name, (tostring(u10.current[a1.CallId] ~= nil)))

                        local v1 = a1
                        updateToast(a1.CallId, if v1.Phase ~= FriendsCallingPhase.Ended then if v1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else if v1.EndReason == FriendsCallingEndReason.None then if v1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else u54[v1.EndReason.Name] or CallToastUpdate.Dismiss)
                    end))
                    Logger:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", a1.CallId, a1.Phase.Name, a1.EndReason.Name, (tostring(u10.current[a1.CallId] ~= nil)))
                    updateToast(a1.CallId, if a1.Phase ~= FriendsCallingPhase.Ended then if a1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else if a1.EndReason == FriendsCallingEndReason.None then if a1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else u54[a1.EndReason.Name] or CallToastUpdate.Dismiss)
                end
            end)
            local u106 = friendsCallingService.ChildRemoved:Connect(function(a1)
                -- Line: 295
                -- upvalues: u100 (val), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), u54 (upval)
                -- upvalues: CallToastUpdate (upval), Logger (upval), u10 (upval), updateToast (upval)
                -- types: a1: table
                local v1 = u100[a1]

                if v1 == nil then
                    return
                end

                v1:Disconnect()

                u100[a1] = nil
                local Dismiss = if a1.Phase ~= FriendsCallingPhase.Ended then
                    if a1.Phase ~= FriendsCallingPhase.Active then
                        CallToastUpdate.Keep
                    else
                        CallToastUpdate.Dismiss
                else
                    if a1.EndReason == FriendsCallingEndReason.None then
                        if a1.Phase ~= FriendsCallingPhase.Active then
                            CallToastUpdate.Keep
                        else
                            CallToastUpdate.Dismiss
                    else
                        u54[a1.EndReason.Name] or CallToastUpdate.Dismiss

                if Dismiss == CallToastUpdate.Keep then
                    Dismiss = CallToastUpdate.Dismiss
                end

                Logger:debug("{} - call released: callId={}, phase={}, endReason={}, update={}, followed={}", script.Name, a1.CallId, a1.Phase.Name, a1.EndReason.Name, Dismiss, (tostring(u10.current[a1.CallId] ~= nil)))
                updateToast(a1.CallId, Dismiss)
            end)

            for i, j in friendsCallingService:GetChildren() do
                if j.ClassName == "FriendsCallingInstance" and u100[j] == nil then
                    u100[j] = (j.Changed:Connect(function(a1)
                        -- Line: 279
                        -- upvalues: Logger (upval), j (val), u10 (upval), updateToast (upval)
                        -- upvalues: FriendsCallingPhase (upval), FriendsCallingEndReason (upval), u54 (upval)
                        -- upvalues: CallToastUpdate (upval)
                        -- types: a1: string
                        Logger:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, a1, j.CallId, j.Phase.Name, j.EndReason.Name, (tostring(u10.current[j.CallId] ~= nil)))

                        local v1 = j
                        updateToast(j.CallId, if v1.Phase ~= FriendsCallingPhase.Ended then if v1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else if v1.EndReason == FriendsCallingEndReason.None then if v1.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else u54[v1.EndReason.Name] or CallToastUpdate.Dismiss)
                    end))
                    Logger:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", j.CallId, j.Phase.Name, j.EndReason.Name, (tostring(u10.current[j.CallId] ~= nil)))
                    updateToast(j.CallId, if j.Phase ~= FriendsCallingPhase.Ended then if j.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else if j.EndReason == FriendsCallingEndReason.None then if j.Phase ~= FriendsCallingPhase.Active then CallToastUpdate.Keep else CallToastUpdate.Dismiss else u54[j.EndReason.Name] or CallToastUpdate.Dismiss)
                end
            end

            return function() -- Line: 325; upvalues: u103 (val), u106 (val), u100 (val)
                u103:Disconnect()
                u106:Disconnect()

                for i, j in u100 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )

    v1 = {friendsCallingService}
    React.useEffect(
        function()
            -- Line: 334
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLua (upval)
            -- upvalues: readCallPayload (upval), HttpService (upval), Logger (upval)
            -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
            -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
            -- upvalues: friendsCallingService (val)
            return LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.VoiceCallReceived,
                function(a1)
                    -- Line: 338
                    -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), readCallPayload (upval), HttpService (upval)
                    -- upvalues: Logger (upval), logFriendsCallingTelemetry (upval)
                    -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
                    -- upvalues: FriendsCallingTelemetryEventType (upval), friendsCallingService (upval)
                    local visualItem = a1 and a1.visualItem

                    if a1 ~= nil and a1.userActionType == "click" and visualItem ~= nil then
                        local callId, conversationId, err, success, u131, v1, v2, v3

                        if not FFlagFriendsCallingDebugTraceLua then
                            local callData = HttpService:JSONDecode(visualItem.actionEventParams).callData
                            callId = HttpService:JSONDecode(callData).callId

                            Logger:debug("{} - toast button: {}, callId={}", script.Name, visualItem.visualItemName, callId)

                            if visualItem.visualItemName == "AnswerCall" then
                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastAnswer, FriendsCallingTelemetryEventType.UserAction, callId)
                                end

                                friendsCallingService:AnswerCall(callId)

                                return
                            end

                            if visualItem.visualItemName == "DeclineCall" then
                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastDecline, FriendsCallingTelemetryEventType.UserAction, callId)
                                end

                                friendsCallingService:EndCall(callId, "ToastEndAction")

                                return
                            end

                            if visualItem.visualItemName == "Call" then
                                v1 = HttpService:JSONDecode(callData)
                                conversationId = v1.conversationId
                                v3 = false

                                if conversationId ~= nil then
                                    v3 = conversationId ~= ""
                                end

                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(
                                        FriendsCallingTelemetrySurface.Toast,
                                        FriendsCallingTelemetryEvent.UserToastCallBack,
                                        FriendsCallingTelemetryEventType.UserAction,
                                        callId,
                                        {hasConversation = v3}
                                    )
                                end

                                if not v3 and v1.inviterUserId == nil then
                                    if FFlagFriendsCallingDebugTraceLua then
                                        logFriendsCallingTelemetry(
                                            FriendsCallingTelemetrySurface.Toast,
                                            FriendsCallingTelemetryEvent.UserToastCallBackFailed,
                                            FriendsCallingTelemetryEventType.Error,
                                            callId,
                                            {error = "no conversation or caller"}
                                        )
                                    end

                                    Logger:warning("{} - Cannot call back {}: no conversation or caller", script.Name, callId)

                                    return
                                end

                                if not v3 then
                                    u131 = {}
                                    u131.participantIds = {v1.inviterUserId}
                                else
                                    u131 = {conversationId = conversationId}
                                end

                                success, err = pcall(function()
                                    -- Line: 411
                                    -- upvalues: friendsCallingService (upval), u131 (val)
                                    friendsCallingService:StartCall(u131)
                                end)

                                if not success then
                                    if FFlagFriendsCallingDebugTraceLua then
                                        logFriendsCallingTelemetry(
                                            FriendsCallingTelemetrySurface.Toast,
                                            FriendsCallingTelemetryEvent.UserToastCallBackFailed,
                                            FriendsCallingTelemetryEventType.Error,
                                            callId,
                                            {error = tostring(err)}
                                        )
                                    end

                                    Logger:warning("{} - Calling back {} failed: {}", script.Name, callId, (tostring(err)))
                                end
                            end

                            return
                        end

                        v1, v2 = readCallPayload(visualItem.actionEventParams)

                        if v2 == nil then
                            return
                        end

                        if v1 == nil and visualItem.visualItemName ~= "Call" then
                            return
                        end

                        Logger:debug("{} - toast button: {}, callId={}", script.Name, visualItem.visualItemName, v1)

                        if visualItem.visualItemName == "AnswerCall" then
                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastAnswer, FriendsCallingTelemetryEventType.UserAction, callId)
                            end

                            friendsCallingService:AnswerCall(callId)

                            return
                        end

                        if visualItem.visualItemName == "DeclineCall" then
                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastDecline, FriendsCallingTelemetryEventType.UserAction, callId)
                            end

                            friendsCallingService:EndCall(callId, "ToastEndAction")

                            return
                        end

                        if visualItem.visualItemName == "Call" then
                            v1 = HttpService:JSONDecode(v2)
                            conversationId = v1.conversationId
                            v3 = false

                            if conversationId ~= nil then
                                v3 = conversationId ~= ""
                            end

                            if FFlagFriendsCallingDebugTraceLua then
                                logFriendsCallingTelemetry(
                                    FriendsCallingTelemetrySurface.Toast,
                                    FriendsCallingTelemetryEvent.UserToastCallBack,
                                    FriendsCallingTelemetryEventType.UserAction,
                                    callId,
                                    {hasConversation = v3}
                                )
                            end

                            if not v3 and v1.inviterUserId == nil then
                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(
                                        FriendsCallingTelemetrySurface.Toast,
                                        FriendsCallingTelemetryEvent.UserToastCallBackFailed,
                                        FriendsCallingTelemetryEventType.Error,
                                        callId,
                                        {error = "no conversation or caller"}
                                    )
                                end

                                Logger:warning("{} - Cannot call back {}: no conversation or caller", script.Name, callId)

                                return
                            end

                            if not v3 then
                                u131 = {}
                                u131.participantIds = {v1.inviterUserId}
                            else
                                u131 = {conversationId = conversationId}
                            end

                            success, err = pcall(function()
                                -- Line: 411
                                -- upvalues: friendsCallingService (upval), u131 (val)
                                friendsCallingService:StartCall(u131)
                            end)

                            if not success then
                                if FFlagFriendsCallingDebugTraceLua then
                                    logFriendsCallingTelemetry(
                                        FriendsCallingTelemetrySurface.Toast,
                                        FriendsCallingTelemetryEvent.UserToastCallBackFailed,
                                        FriendsCallingTelemetryEventType.Error,
                                        callId,
                                        {error = tostring(err)}
                                    )
                                end

                                Logger:warning("{} - Calling back {} failed: {}", script.Name, callId, (tostring(err)))
                            end
                        end
                    end
                end
            )
        end,
        v1
    )

    return nil
end