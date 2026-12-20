-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameInfo
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)

return function(a1) -- Line: 15; upvalues: React (val), DataHydration (val), SignalsReact (val)
    local u3 = tostring(a1)
    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 18; upvalues: DataHydration (upval), u3 (val)
                return DataHydration.Game.getGameInfoStore(false).getGameInfo(u3).data
            end,
            {u3}
        ))
    )
end