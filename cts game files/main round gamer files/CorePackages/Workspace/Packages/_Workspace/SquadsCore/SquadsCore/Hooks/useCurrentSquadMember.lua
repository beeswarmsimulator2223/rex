-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useCurrentSquadMember
-- Decompile time: 1.99 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useCurrentSquadSelector = require(Parent.RoduxSquads).Hooks.useCurrentSquadSelector

function useCurrentSquadMember(a1)
    -- Line: 12
    -- upvalues: useCurrentSquadSelector (val), React (val), Cryo (val)
    -- types: a1: number
    local u2 = useCurrentSquadSelector()
    local v1 = {u2}
    local u8 = React.useMemo(
        function() -- Line: 14; upvalues: u2 (val)
            if u2 then
                return u2.members
            end

            return {}
        end,
        v1
    )

    return (React.useMemo(
        function() -- Line: 21; upvalues: Cryo (upval), u8 (val), a1 (val)
            local v1 = Cryo.List.findWhere(
                u8,
                function(a1_2) -- Line: 22; upvalues: a1 (upval)
                    return a1_2.userId == a1
                end
            )

            if v1 then
                return u8[v1]
            end

            return nil
        end,
        {u8, a1}
    ))
end

return useCurrentSquadMember