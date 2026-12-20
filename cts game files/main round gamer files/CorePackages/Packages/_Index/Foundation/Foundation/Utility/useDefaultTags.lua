-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useDefaultTags
-- Decompile time: 1.21 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Components.Types)

local Dash = require(Parent.Dash)
local React = require(Parent.React)

return function(a1, a2) -- Line: 10; upvalues: React (val), Dash (val); types: a2: string
    return React.useMemo(
        function() -- Line: 11; upvalues: a1 (val), a2 (val), Dash (upval)
            if a1 == nil then
                return a2
            end

            if type(a1) == "string" then
                return (("%* %*"):format(a2, a1))
            end

            return (Dash.join(
                a1,
                {[a2] = true}
            ))
        end,
        {a1, a2}
    )
end