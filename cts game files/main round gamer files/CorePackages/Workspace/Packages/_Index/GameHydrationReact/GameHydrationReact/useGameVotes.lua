-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameVotes
-- Decompile time: 0.59 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)

return function(a1) -- Line: 14; upvalues: React (val), DataHydration (val), SignalsReact (val)
    local u3 = tostring(a1)
    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 17; upvalues: DataHydration (upval), u3 (val)
                return DataHydration.Game.getVotesStore(false).getVote(u3).data
            end,
            {u3}
        ))
    )
end