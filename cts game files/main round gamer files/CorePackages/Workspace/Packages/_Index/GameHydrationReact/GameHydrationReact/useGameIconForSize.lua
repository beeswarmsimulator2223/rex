-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameIconForSize
-- Decompile time: 0.81 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)

return function(a1, a2) -- Line: 17; upvalues: React (val), DataHydration (val), SignalsReact (val)
    local u4 = tostring(a1)
    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 20; upvalues: DataHydration (upval), u4 (val), a2 (val)
                local u8 = DataHydration.Game.getGameIconStore(false).getGameIcon(u4, a2)
                return function(a1) -- Line: 22; upvalues: u8 (val)
                    local v1 = u8.data(a1)

                    if v1 then
                        return v1.url
                    end

                    return nil
                end
            end,
            {u4, a2}
        ))
    )
end