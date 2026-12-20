-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useSquadState
-- Decompile time: 2.83 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local React = require(Parent.React)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local NetworkStatus = require(SquadsCore.Http.RoduxNetworking).Enum.NetworkStatus
local SquadState = require(SquadsCore.Enums.SquadState)
local useCurrentSquadId = require(SquadsCore.Hooks.useCurrentSquadId)
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function()
    -- Line: 13
    -- upvalues: useCurrentSquadId (val), React (val), NetworkingSquads (val), useSelector (val), SquadState (val)
    -- upvalues: NetworkStatus (val)
    local v1 = useCurrentSquadId() or ""
    local v2 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 16; upvalues: NetworkingSquads (upval)
                return NetworkingSquads.JoinSquad.getStatus(
                    a1,
                    {}
                )
            end,
            {}
        ))
    )
    local v3 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 21; upvalues: NetworkingSquads (upval)
                return NetworkingSquads.CreateOrJoinSquad.getStatus(
                    a1,
                    {}
                )
            end,
            {}
        ))
    )
    local Idle = SquadState.Idle

    if v1 ~= "" then
        return SquadState.Active
    end

    if v2 == NetworkStatus.Fetching or v3 == NetworkStatus.Fetching then
        Idle = SquadState.Initializing
    end

    return Idle
end