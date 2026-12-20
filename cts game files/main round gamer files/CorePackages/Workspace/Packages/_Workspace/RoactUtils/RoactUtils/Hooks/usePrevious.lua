-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.usePrevious
-- Decompile time: 3.15 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val)
    local u4 = React.useRef(nil)
    React.useEffect(function() -- Line: 12; upvalues: u4 (val), a1 (val)
        u4.current = a1
    end)

    return u4.current
end