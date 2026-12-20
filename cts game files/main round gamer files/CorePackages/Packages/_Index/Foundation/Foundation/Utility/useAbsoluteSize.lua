-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useAbsoluteSize
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 8; upvalues: React (val); types: a1: function?
    local v1, u5 = React.useState(Vector2.zero)
    local v2 = {a1}

    return v1,
        (React.useCallback(
            function(a1_2) -- Line: 11; upvalues: u5 (val), a1 (val); types: a1_2: userdata
                u5(a1_2.AbsoluteSize)

                if a1 then
                    a1(a1_2)
                end
            end,
            v2
        ))
end