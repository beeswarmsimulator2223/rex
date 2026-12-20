-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.validatePropsWithForwardRef
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local Roact = require(Parent.Roact)

return function(a1) -- Line: 6; upvalues: Roact (val)
    a1.forwardRef = a1[Roact.Ref]
    a1[Roact.Ref] = nil

    return a1
end