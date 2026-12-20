-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useEntities
-- Decompile time: 0.84 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)

require(UserList.Common.Enums)
require(UserList.Common.Types)

return function(a1) -- Line: 19; upvalues: React (val); types: a1: table
    return (React.useMemo(
        function() -- Line: 20; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1 do
                v1[j.id] = j
            end

            return {entitiesMap = v1}
        end,
        {a1}
    ))
end