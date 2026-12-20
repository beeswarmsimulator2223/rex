-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useEffectOnce
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("MomentsCreationFlow")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 6; upvalues: React (val); types: a1: function
    local u5 = React.useRef(false)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 9; upvalues: a2 (val), u5 (val), a1 (val)
            if a2 and not u5.current then
                a1()

                u5.current = true
            end
        end,
        v1
    )
end