-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Hooks.useTextFieldValue
-- Decompile time: 4.59 ms

local Parent = (script:FindFirstAncestor("AccountUpgrade")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 17; upvalues: React (val); types: a1: string?, a2: function
    local v1, u6 = React.useState(a1 or "")
    local u10 = React.useRef(v1)
    local v2 = {a2}

    return {
        value = v1,
        valueRef = u10,
        onChanged = React.useCallback(
            function(a1) -- Line: 21; upvalues: u10 (val), u6 (val), a2 (val); types: a1: string
                u10.current = a1
                u6(a1)
                a2(a1)
            end,
            v2
        ),
    }
end