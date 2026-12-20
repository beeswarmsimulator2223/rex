-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.computeStatColumns
-- Decompile time: 3.74 ms

local Parent = script.Parent.Parent.Parent
require(Parent.LeaderboardStore)

return function(a1, a2) -- Line: 19; types: a2: number
    if not a1 then
        return {}
    end

    local u3 = {}
    a1.iterateData(
        function(a1, a2) -- Line: 25; upvalues: u3 (val)
            table.insert(
                u3,
                {name = a1, order = a2.order(false)}
            )
        end,
        false
    )

    table.sort(
        u3,
        function(a1, a2) -- Line: 29
            return a1.order < a2.order
        end
    )

    local v1 = {}

    for i, v in ipairs(u3) do
        if a2 < i then
            break
        end

        table.insert(
            v1,
            {name = v.name, order = v.order}
        )
    end

    return v1
end