-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useInGameUserIds
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 5; upvalues: React (val); types: a1: string, a2: table
    return React.useMemo(
        function() -- Line: 6; upvalues: a1 (val), a2 (val)
            if a1 and a2 then
                local v1 = {}

                for i, j in a2 do
                    if i ~= a1 then
                        table.insert(v1, i)
                    end
                end

                return v1
            end

            return {}
        end,
        {a1, a2}
    )
end