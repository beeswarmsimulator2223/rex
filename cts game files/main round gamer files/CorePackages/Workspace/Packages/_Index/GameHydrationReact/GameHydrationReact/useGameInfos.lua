-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameInfos
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local u20 = Signals.createSignal(false)
local u21 = {}

return function(a1)
    -- Line: 24
    -- upvalues: React (val), DataHydration (val), u20 (val), u21 (val), SignalsReact (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (tostring(j)))
    end

    table.sort(v1)

    local u19 = table.concat(v1, ",")
    local v2 = {u19}
    local u25 = React.useMemo(
        function() -- Line: 33; upvalues: u19 (val)
            if u19 == "" then
                return {}
            end

            return (string.split(u19, ","))
        end,
        v2
    )

    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 37; upvalues: DataHydration (upval), u25 (val), u20 (upval), u21 (upval)
                local u7 = DataHydration.Game.getGameInfoStore(false).getGameInfos(u25)
                return function(a1) -- Line: 39; upvalues: u7 (val), u20 (upval), u21 (upval)
                    local v1

                    if next(u7) == nil then
                        u20(a1)
                        return u21
                    end

                    local v2 = {}

                    for i, j in u7 do
                        v1 = j.data(a1)

                        if v1 then
                            v2[i] = v1
                        end
                    end

                    return v2
                end
            end,
            {u25}
        ))
    )
end