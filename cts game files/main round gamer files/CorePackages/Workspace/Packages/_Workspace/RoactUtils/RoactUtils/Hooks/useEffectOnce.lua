-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useEffectOnce
-- Decompile time: 2.38 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 9; upvalues: React (val); types: a1: function
    local u5 = React.useRef(false)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 12; upvalues: a2 (val), u5 (val), a1 (val)
            if a2 and not u5.current then
                a1()

                u5.current = true
            end
        end,
        v1
    )
end