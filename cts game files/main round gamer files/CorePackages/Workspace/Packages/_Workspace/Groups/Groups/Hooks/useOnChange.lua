-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useOnChange
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 9; upvalues: React (val); types: a2: function
    local u5 = React.useRef(a1)
    local v1 = {a1, a2}

    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val), u5 (val), a2 (val)
            if a1 ~= u5.current then
                u5.current = a1
                a2()
            end
        end,
        v1
    )
end