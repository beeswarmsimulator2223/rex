-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useLocalRobuxBalance
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("RobloxAppHooks")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalUserId = require(script.Parent.useLocalUserId)

return function() -- Line: 7; upvalues: useLocalUserId (val), useSelector (val)
    local u1 = useLocalUserId()
    return useSelector(function(a1) -- Line: 9; upvalues: u1 (val)
        return a1.UserRobux[u1]
    end)
end