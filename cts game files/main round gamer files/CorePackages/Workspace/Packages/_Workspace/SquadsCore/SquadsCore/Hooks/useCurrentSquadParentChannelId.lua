-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useCurrentSquadParentChannelId
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local React = require(Parent.React)
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

function useCurrentSquadParentChannelId() -- Line: 7; upvalues: React (val), useSelector (val)
    return (useSelector(
        (React.useCallback(
            function(a1) -- Line: 8
                if a1.Squad
                    and a1.Squad.Squad
                    and a1.Squad.Squad.currentSquad
                    and a1.Squad.Squad.currentSquad.parentChannelId ~= "" then
                    return a1.Squad.Squad.currentSquad.parentChannelId
                end

                return nil
            end,
            {}
        ))
    ))
end

return useCurrentSquadParentChannelId