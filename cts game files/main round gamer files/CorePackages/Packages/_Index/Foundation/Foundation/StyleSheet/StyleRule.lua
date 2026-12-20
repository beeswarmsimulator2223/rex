-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.StyleRule
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 13; upvalues: React (val); types: a1: table
    return React.createElement(
        "StyleRule",
        {
            Priority = a1.Priority or 1,
            Selector = a1.Selector,
            ref = React.useCallback(
                function(a1_2) -- Line: 14; upvalues: a1 (val)
                    if a1_2 ~= nil then
                        a1_2:SetProperties(a1.properties)
                    end
                end,
                {a1.properties}
            ),
        }
    )
end)