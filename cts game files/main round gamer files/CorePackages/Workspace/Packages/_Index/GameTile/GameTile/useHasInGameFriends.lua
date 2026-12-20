-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useHasInGameFriends
-- Decompile time: 1.15 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 7; upvalues: React (val); types: a3: table
    return (React.useMemo(
        function() -- Line: 8; upvalues: a1 (val), a2 (val), a3 (val)
            if a1 and a2 and a3 then
                local v1

                for k, v in pairs(a3) do
                    if v ~= a1 then
                        v1 = a2[v]

                        if v1 and v1.isFriend then
                            return true
                        end
                    end
                end

                return false
            end

            return false
        end,
        {a1, a2, a3}
    ))
end