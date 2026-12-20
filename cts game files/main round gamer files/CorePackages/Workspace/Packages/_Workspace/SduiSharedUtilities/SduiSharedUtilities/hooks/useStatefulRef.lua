-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useStatefulRef
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 5; upvalues: React (val)
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    return v1,
        (React.useCallback(
            function(a1_2) -- Line: 7; upvalues: a1 (val), u5 (val); types: a1_2: userdata
                if typeof(a1) == "function" then
                    a1(a1_2)
                elseif typeof(a1) == "table" then
                    a1.current = a1_2
                end

                u5(a1_2)
            end,
            v2
        ))
end