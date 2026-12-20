-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useSizeAdjustedEntries
-- Decompile time: 1.70 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: React (val), Cryo (val)
    -- types: a1: table, a2: number?, a3: number?
    return React.useMemo(
        function() -- Line: 8; upvalues: a1 (val), Cryo (upval), a2 (val), a3 (val)
            local join, new, spanOverride, v1, v2, v3, v4
            local v5 = {}
            local v6 = false

            for i, j in a1 do
                spanOverride = j.spanOverride

                if spanOverride then
                    v6 = true
                    v3 = spanOverride.colSpan or 1
                    v4 = spanOverride.rowSpan or 1
                    join = Cryo.Dictionary.join
                    v1 = {}
                    new = UDim2.new
                    v2 = a3 or 0
                    v1.sizeOverride = new(v3, (a2 or 0) * (v3 - 1), v4, v2 * (v4 - 1))

                    table.insert(v5, (join(j, v1)))
                else
                    table.insert(v5, j)
                end
            end

            if not v6 then
                return a1
            end

            return v5
        end,
        {a1, a2, a3}
    )
end