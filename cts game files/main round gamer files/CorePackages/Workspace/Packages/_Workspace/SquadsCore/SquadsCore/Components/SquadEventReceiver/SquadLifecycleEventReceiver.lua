-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadLifecycleEventReceiver
-- Decompile time: 18.60 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local MessageBusService = game:GetService("MessageBusService")
local Constants = require(SquadsCore.Common.Constants)
local Logger = require(SquadsCore.Logger)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadState = require(SquadsCore.Enums.SquadState)
local SquadViewFlags = require(SquadsCore.Components.SquadExternalContractProvider.SquadViewFlags)
local fetchActiveSquad = require(SquadsCore.Thunks.fetchActiveSquad)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local useSquadState = require(SquadsCore.Hooks.useSquadState)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local LuauPolyfill = require(Parent.LuauPolyfill)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local clearInterval = LuauPolyfill.clearInterval
local clearTimeout = LuauPolyfill.clearTimeout
local setInterval = LuauPolyfill.setInterval
local setTimeout = LuauPolyfill.setTimeout
local u75 = game:DefineFastInt("ActiveSquadPollingCardIntervalSeconds", 30)
local u81 = game:DefineFastInt("ActiveSquadPollingLobbyIntervalSeconds", 60)
local u87 = game:DefineFastInt("ActiveSquadPollingIdleIntervalSeconds", 120)
local u93 = game:DefineFastInt("ActiveSquadInitPollingDelaySeconds", 3)
local MessageId = MessageBusService:GetMessageId("Realtime", "appResume")

return function(a1)
    -- Line: 41
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useSquadState (val), setTimeout (val), fetchActiveSquad (val), u93 (val), clearTimeout (val)
    -- upvalues: SquadViewFlags (val), u75 (val), u81 (val), u87 (val), setInterval (val), clearInterval (val)
    -- upvalues: RealtimeDelivery (val), Constants (val), Logger (val), serializeTable (val), RoduxSquads (val)
    -- upvalues: SquadState (val), MessageBusService (val), MessageId (val)
    local u2 = useDispatch()
    local u7 = tonumber((useLocalUserId())) or 0
    local u11, u12 = React.useState(false)
    local u18 = React.useContext(SquadExternalContractContext).useSquadViewFlags()
    local u20 = useSquadState()
    local u24, u25 = React.useState(-1)
    local useEffect = React.useEffect
    local v1 = {a1.currentSquadId}

    useEffect(
        function()
            -- Line: 54
            -- upvalues: u12 (val), a1 (val), setTimeout (upval), u2 (val), fetchActiveSquad (upval), u93 (upval)
            -- upvalues: clearTimeout (upval)
            u12(false)

            local u10 = if a1.currentSquadId == "" then
                nil
            else
                setTimeout(
                    function() -- Line: 57; upvalues: u2 (upval), fetchActiveSquad (upval), u12 (upval)
                        u2(fetchActiveSquad())
                        u12(true)
                    end,
                    u93 * 1000
                )

            return function() -- Line: 63; upvalues: u10 (val), clearTimeout (upval)
                if u10 then
                    clearTimeout(u10)
                end
            end
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.currentSquadId, u18, u24, u11}

    useEffect_2(
        function()
            -- Line: 73
            -- upvalues: u18 (val), SquadViewFlags (upval), u75 (upval), u81 (upval), u87 (upval), u11 (val), a1 (val)
            -- upvalues: setInterval (upval), u2 (val), fetchActiveSquad (upval), clearInterval (upval)
            local v1 = if bit32.band(u18, SquadViewFlags.SquadSystemMessage) == 0 then
                if bit32.band(u18, SquadViewFlags.SquadLobby) == 0 then u87 else u81
            else
                u75
            local u24 = if not u11 or a1.currentSquadId == "" then
                nil
            else
                setInterval(
                    function() -- Line: 85; upvalues: u2 (upval), fetchActiveSquad (upval)
                        u2(fetchActiveSquad())
                    end,
                    v1 * 1000
                )

            return function() -- Line: 90; upvalues: u24 (ref), clearInterval (upval)
                if u24 then
                    clearInterval(u24)
                end
            end
        end,
        v1
    )

    v1 = {u2, fetchActiveSquad, u25, u24}
    local u49 = React.useCallback(
        function(a1)
            -- Line: 101
            -- upvalues: u24 (val), u2 (val), fetchActiveSquad (upval), u25 (val)
            -- types: a1: number
            if u24 < a1 then
                (u2((fetchActiveSquad()))):andThen(function() -- Line: 103; upvalues: u25 (upval), a1 (val)
                    u25(a1)
                end)
            end
        end,
        v1
    )
    local useRealtimeNamespace = RealtimeDelivery.useRealtimeNamespace
    local COMMUNICATION_CHANNEL_RTN_NAMESPACE = Constants.COMMUNICATION_CHANNEL_RTN_NAMESPACE
    local v2 = {a1.currentSquadId, u2, u7, u49, u20}

    useRealtimeNamespace(
        COMMUNICATION_CHANNEL_RTN_NAMESPACE,
        function(a1_2)
            -- Line: 110
            -- upvalues: Constants (upval), Logger (upval), serializeTable (upval), a1 (val), u7 (val), u2 (val)
            -- upvalues: RoduxSquads (upval), u49 (val), u20 (val), SquadState (upval)
            if a1_2.ChannelType == Constants.SQUAD_CHANNEL_TYPE then
                Logger:debug("Squad RTN received. Detail: {}, CurrentSquadId: {}, LocalUserId: {}", serializeTable(a1_2), a1.currentSquadId, u7)

                if a1.currentSquadId == a1_2.ChannelId then
                    if a1_2.Type ~= Constants.CHANNEL_LOCAL_USER_REMOVED_DETAIL_TYPE
                        and a1_2.Type ~= Constants.CHANNEL_DELETED_DETAIL_TYPE then
                        if a1_2.Type ~= Constants.CHANNEL_PARTICIPANT_ADDED_DETAIL_TYPE
                            and a1_2.Type ~= Constants.CHANNEL_PARTICIPANT_REMOVED_DETAIL_TYPE
                            and a1_2.Type ~= Constants.CHANNEL_UPDATED_DETAIL_TYPE
                            and a1_2.Type ~= Constants.CHANNEL_PARTICIPANT_INVITED_DETAIL_TYPE then
                            return
                        end

                        u49(a1_2.SequenceNumber)

                        return
                    end

                    u2(RoduxSquads.Actions.CurrentSquadUpdated(nil))

                    return
                end

                if u20 ~= SquadState.Initializing then
                    local Actor = a1_2.Actor

                    if Actor then
                        Actor = false

                        if a1_2.Actor.Type == "User" then
                            Actor = a1_2.Actor.Id == tostring(u7)
                        end
                    end

                    if a1_2.Type == Constants.CHANNEL_CREATED_DETAIL_TYPE and Actor then
                        u49(a1_2.SequenceNumber)
                        return
                    end

                    if a1_2.Type == Constants.CHANNEL_LOCAL_USER_ADDED_DETAIL_TYPE then
                        u49(a1_2.SequenceNumber)
                    end
                end
            end
        end,
        v2
    )

    local useEffect_3 = React.useEffect
    local v3 = {a1.currentSquadId, u2}

    useEffect_3(
        function()
            -- Line: 166
            -- upvalues: MessageBusService (upval), MessageId (upval), a1 (val), u2 (val), fetchActiveSquad (upval)
            local u7 = MessageBusService:Subscribe(
                MessageId,
                function() -- Line: 167; upvalues: a1 (upval), u2 (upval), fetchActiveSquad (upval)
                    if a1.currentSquadId ~= "" then
                        u2(fetchActiveSquad())
                    end
                end,
                false,
                true
            )
            return function() -- Line: 172; upvalues: u7 (val)
                if u7 then
                    u7:Disconnect()
                end
            end
        end,
        v3
    )

    return nil
end