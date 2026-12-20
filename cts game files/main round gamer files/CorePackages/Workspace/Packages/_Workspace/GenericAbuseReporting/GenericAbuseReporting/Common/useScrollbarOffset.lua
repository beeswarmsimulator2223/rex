-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.useScrollbarOffset
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 8; upvalues: React (val); types: a1: userdata, a2: userdata
    local v1, u6 = React.useState(false)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val), a2 (val), u6 (val)
            if a2.Y < a1.Y then
                u6(true)
                return
            end

            u6(false)
        end,
        v2
    )

    if v1 then
        return 16
    end

    return 0
end