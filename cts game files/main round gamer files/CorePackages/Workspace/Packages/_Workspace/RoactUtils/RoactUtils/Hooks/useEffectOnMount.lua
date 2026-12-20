-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useEffectOnMount
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: function
    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val)
            a1()
        end,
        {}
    )
end