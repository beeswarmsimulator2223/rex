-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useRecipientIds
-- Decompile time: 2.67 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1) -- Line: 6; upvalues: useSelector (val)
    local v1
    local v2 = useSelector(function(a1) -- Line: 7
        return (tonumber(a1.LocalUserId))
    end)
    local participants = a1 and a1.participants or {}
    local v3 = {}

    for i, j in participants do
        v1 = tonumber(j)

        if v1 and v1 ~= v2 then
            table.insert(v3, v1)
        end
    end

    return v3
end