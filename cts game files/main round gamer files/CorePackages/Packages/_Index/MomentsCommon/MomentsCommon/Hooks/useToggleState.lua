-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useToggleState
-- Decompile time: 1.22 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 14; upvalues: React (val)
    local v1, u5 = React.useState(a1 or false)
    return {
        enabled = v1,
        enable = React.useCallback(
            function() -- Line: 17; upvalues: u5 (val)
                u5(true)
            end,
            {}
        ),
        disable = React.useCallback(
            function() -- Line: 21; upvalues: u5 (val)
                u5(false)
            end,
            {}
        ),
        toggle = React.useCallback(
            function() -- Line: 25; upvalues: u5 (val)
                u5(function(a1) -- Line: 26
                    return not a1
                end)
            end,
            {}
        ),
        set = u5,
    }
end