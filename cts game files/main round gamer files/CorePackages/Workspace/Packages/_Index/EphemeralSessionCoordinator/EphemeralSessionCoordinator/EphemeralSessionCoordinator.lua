-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EphemeralSessionCoordinator.EphemeralSessionCoordinator.EphemeralSessionCoordinator
-- Decompile time: 6.28 ms

local FriendsCallingService = game:GetService("FriendsCallingService")
local EphemeralSessionCoordinator = script:FindFirstAncestor("EphemeralSessionCoordinator")
local Parent = EphemeralSessionCoordinator.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local useDispatch = RoactRodux.useDispatch
local useSelector = RoactRodux.useSelector
local GetFriendsCallingStore = require(Parent.FriendsCalling.GetFriendsCallingStore)
local Http = require(Parent.SquadsCore.Http)
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local Logger = require(EphemeralSessionCoordinator.Logger)
local NetworkingSquads = Http.NetworkingSquads
local NetworkStatus = Http.RoduxNetworking.Enum.NetworkStatus
local u55 = {Call = "Call", Squad = "Squad", None = "None"}

local function selectIsSquadPaused(a1) -- Line: 53; types: a1: table
    local Squad = a1.Squad and a1.Squad.Squad

    if Squad and Squad.currentSquadPersist then
        return Squad.currentSquadPersist.isPaused
    end

    return false
end

local function selectIsJoiningSquad(a1)
    -- Line: 58
    -- upvalues: NetworkingSquads (val), NetworkStatus (val)
    -- types: a1: table
    if a1.Squad == nil then
        return false
    end

    local v1 = true

    if (NetworkingSquads.JoinSquad.getStatus(
        a1,
        {}
    )) ~= NetworkStatus.Fetching then
        v1 = true

        if (NetworkingSquads.CreateOrJoinSquad.getStatus(
            a1,
            {}
        )) ~= NetworkStatus.Fetching then
            v1 = (NetworkingSquads.ActOnPartyNudge.getStatus(
                a1,
                {}
            )) == NetworkStatus.Fetching
        end
    end

    return v1
end

local function endCall(a1) -- Line: 69; upvalues: FriendsCallingService (val), Logger (val); types: a1: string
    local success, err = pcall(function() -- Line: 70; upvalues: FriendsCallingService (upval), a1 (val)
        FriendsCallingService:EndCall(a1, "LuaEndAction")
    end)

    if not success then
        Logger:warning("FriendsCallingService:EndCall failed for {}: {}", a1, (tostring(err)))
    end

    return success
end

local function isCallLive(a1) -- Line: 81; upvalues: FriendsCallingService (val); types: a1: string
    for i, j in FriendsCallingService:GetChildren() do
        if j.ClassName == "FriendsCallingInstance" and j.CallId == a1 then
            return j.Phase ~= Enum.FriendsCallingPhase.Ended
        end
    end

    return false
end

local function pickWinner(a1, a2, a3, a4) -- Line: 93; types: a1: table?, a2: string, a3: string, a4: string?
    local isJoiningSquad

    if a1 == nil then
        return "Call"
    end

    if a1.callId ~= a2 then
        isJoiningSquad = false

        if a1.winner == "Squad" then
            isJoiningSquad = a1.squadId == a3
        end
    else
        isJoiningSquad = true

        if a3 == a4 then
            isJoiningSquad = a1.isJoiningSquad
        end
    end

    if isJoiningSquad then
        return "Squad"
    end

    return "Call"
end

local function resolveConflict(a1, a2, a3, a4)
    -- Line: 108
    -- upvalues: u55 (val), Logger (val), FriendsCallingService (val), isCallLive (val)
    -- types: a1: table?, a2: string?, a3: string?, a4: string?
    if a2 ~= nil and a3 ~= nil then
        local Call

        if a1 ~= nil and a1.callId == a2 and a1.squadId == a3 then
            return a1.winner, false
        end

        if a1 ~= nil then
            local isJoiningSquad

            if a1.callId ~= a2 then
                isJoiningSquad = false

                if a1.winner == u55.Squad then
                    isJoiningSquad = a1.squadId == a3
                end
            else
                isJoiningSquad = true

                if a3 == a4 then
                    isJoiningSquad = a1.isJoiningSquad
                end
            end

            Call = if not isJoiningSquad then u55.Call else u55.Squad
        else
            Call = u55.Call
        end

        if Call == "Squad" then
            Logger:info("Squad {} is newer than call {}, ending the call", a3, a2)

            local success, err = pcall(function() -- Line: 70; upvalues: FriendsCallingService (upval), a2 (val)
                FriendsCallingService:EndCall(a2, "LuaEndAction")
            end)

            if not success then
                Logger:warning("FriendsCallingService:EndCall failed for {}: {}", a2, (tostring(err)))
            end

            if not success then
                Call = if not isCallLive(a2) then "None" else "Call"
            end
        end

        return Call, Call == "Call"
    end

    return "None", false
end

return function()
    -- Line: 132
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), useSignalState (val)
    -- upvalues: GetFriendsCallingStore (val), useCurrentSquadId (val), useSelector (val), selectIsSquadPaused (val)
    -- upvalues: selectIsJoiningSquad (val), resolveConflict (val), Logger (val), leaveSquad (val)
    local u1 = useDispatch()
    local u5 = React.useContext(SquadExternalContractContext)
    local u11 = useSignalState(GetFriendsCallingStore(false).getCallId)
    local u13 = useCurrentSquadId()
    local u16 = useSelector(selectIsSquadPaused)
    local u19 = useSelector(selectIsJoiningSquad)
    local u23 = React.useRef(nil)
    local u27 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {u11, u13, u16, u19, u1, u5.setSquadPrompt, u5.squadLocation}

    useEffect(
        function()
            -- Line: 143
            -- upvalues: u16 (val), u23 (val), u11 (val), u27 (val), resolveConflict (upval), u13 (val), u19 (val)
            -- upvalues: Logger (upval), u1 (val), leaveSquad (upval), u5 (val)
            if u16 then
                u23.current = nil
                return
            end

            local current = u23.current

            if current == nil or current.callId ~= u11 then
                u27.current = nil
            end

            local v1, v2 = resolveConflict(current, u11, u13, u27.current)
            u23.current = {callId = u11, squadId = u13, isJoiningSquad = u19, winner = v1}

            if v2 then
                Logger:info("Call {} is active in squad {}, leaving the squad", u11, u13)

                u27.current = u13
                u1(leaveSquad(nil, u5.setSquadPrompt, nil, u5.squadLocation, true))
            end
        end,
        v1
    )

    return nil
end