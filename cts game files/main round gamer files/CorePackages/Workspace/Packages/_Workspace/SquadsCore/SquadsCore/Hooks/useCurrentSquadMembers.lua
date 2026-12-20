-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useCurrentSquadMembers
-- Decompile time: 2.11 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local React = require(Parent.React)
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

function useCurrentSquadMembers() -- Line: 7; upvalues: React (val), useSelector (val)
    return (useSelector(
        (React.useCallback(
            function(a1) -- Line: 8
                if a1.Squad
                    and a1.Squad.Squad
                    and a1.Squad.Squad.currentSquad
                    and a1.Squad.Squad.currentSquad.members then
                    return a1.Squad.Squad.currentSquad.members
                end

                return nil
            end,
            {}
        ))
    ))
end

return useCurrentSquadMembers