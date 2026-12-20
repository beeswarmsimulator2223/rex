-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Hooks.useCanAccessParty
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

return function() -- Line: 5; upvalues: useAppPolicy (val)
    return useAppPolicy(function(a1) -- Line: 6
        return a1.getCanAccessParty()
    end)
end