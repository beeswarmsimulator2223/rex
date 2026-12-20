-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetUserFromId
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1) -- Line: 6; upvalues: useSelector (val); types: a1: string?
    return useSelector(function(a1_2) -- Line: 7; upvalues: a1 (val)
        if a1 then
            return a1_2.Users[a1]
        end

        return nil
    end)
end