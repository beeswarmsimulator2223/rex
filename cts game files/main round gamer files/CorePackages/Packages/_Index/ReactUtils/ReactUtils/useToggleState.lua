-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useToggleState
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 7; upvalues: React (val)
    local v1, u5 = React.useState(a1 or false)
    return {
        enabled = v1,
        enable = React.useCallback(
            function() -- Line: 16; upvalues: u5 (val)
                u5(true)
            end,
            {}
        ),
        disable = React.useCallback(
            function() -- Line: 20; upvalues: u5 (val)
                u5(false)
            end,
            {}
        ),
        toggle = React.useCallback(
            function() -- Line: 24; upvalues: u5 (val)
                u5(function(a1) -- Line: 25
                    return not a1
                end)
            end,
            {}
        ),
        set = u5,
    }
end