-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Hooks.useRealNamesInDisplayNamesEnabled
-- Decompile time: 0.36 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

return function() -- Line: 5; upvalues: useAppPolicy (val)
    return useAppPolicy(function(a1) -- Line: 6
        return a1.getRealNamesInDisplayNamesEnabled()
    end)
end