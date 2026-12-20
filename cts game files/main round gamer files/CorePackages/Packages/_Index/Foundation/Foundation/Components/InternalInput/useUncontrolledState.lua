-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInput.useUncontrolledState
-- Decompile time: 1.39 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 6; upvalues: React (val); types: a1: boolean?, a2: function
    local v1, u6 = React.useState(a1 or false)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 8; upvalues: a1 (val), u6 (val)
            if a1 ~= nil then
                u6(a1)
            end
        end,
        v2
    )

    v2 = {a1, a2}

    return v1,
        (React.useCallback(
            function(a1_2) -- Line: 14; upvalues: a1 (val), u6 (val), a2 (val); types: a1_2: boolean
                if a1 == nil then
                    u6(a1_2)
                end

                a2(a1_2)
            end,
            v2
        ))
end