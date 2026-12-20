-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetUsers
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function() -- Line: 6; upvalues: useSelector (val)
    return useSelector(function(a1) -- Line: 7
        return a1.Users
    end)
end