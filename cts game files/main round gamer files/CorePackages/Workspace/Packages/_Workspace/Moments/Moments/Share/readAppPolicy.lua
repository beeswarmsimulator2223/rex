-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.readAppPolicy
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local u12 = require(Parent.PolicyProvider).GetPolicyImplementations.MemStorageService("app-policy")

return function() -- Line: 9; upvalues: u12 (val)
    return u12.read()
end