-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useTableWrappedCallbackRef
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val)
    local u4 = React.useRef(nil)
    React.useImperativeHandle(
        a1,
        function() -- Line: 20; upvalues: u4 (val)
            return u4.current
        end
    )

    return u4
end