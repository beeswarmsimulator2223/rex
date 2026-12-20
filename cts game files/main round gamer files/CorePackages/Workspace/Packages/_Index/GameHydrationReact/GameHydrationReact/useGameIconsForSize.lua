-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.useGameIconsForSize
-- Decompile time: 1.84 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local u20 = Signals.createSignal(false)
local u21 = {}

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: React (val), DataHydration (val), u20 (val), u21 (val), SignalsReact (val)
    -- types: a1: table, a3: boolean?
    local u3 = {}

    for i, j in a1 do
        table.insert(u3, (tostring(j)))
    end

    table.sort(u3)

    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 34
                -- upvalues: DataHydration (upval), a3 (val), u3 (val), a2 (val), u20 (upval), u21 (upval)
                local v1 = DataHydration.Game.getGameIconStore(false)
                local u13 = if not a3 then
                    v1.getGameIcons(u3, a2)
                else
                    v1.getAndFetchGameIcons(u3, a2)

                return function(a1) -- Line: 39; upvalues: u13 (val), u20 (upval), u21 (upval)
                    local v1

                    if next(u13) == nil then
                        u20(a1)
                        return u21
                    end

                    local v2 = {}

                    for i, j in u13 do
                        v1 = j.data(a1)

                        if v1 and v1.url then
                            v2[i] = v1.url
                        end
                    end

                    return v2
                end
            end,
            {table.concat(u3, ","), a2, a3}
        ))
    )
end