-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.useCompositionPlacement
-- Decompile time: 1.54 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local CompositionPlacement = require(ViewRecyclerReact.ReactAdapter.Private.CompositionPlacement)

require(ViewRecyclerReact.Parent.ViewRecycler)

local React = require(ViewRecyclerReact.Parent.React)
require(script.Parent.RecyclingRoot)

return function(a1, a2, a3) -- Line: 8; upvalues: React (val), CompositionPlacement (val); types: a2: number?
    local u6 = React.useState(function()
        -- Line: 13
        -- upvalues: a1 (val), a2 (val), a3 (val), CompositionPlacement (upval)
        return CompositionPlacement.new(
            (a1.getScope({maxPoolSize = a2, diagnostics = a3}))
        )
    end)
    local v1 = {u6}

    React.useLayoutEffect(
        function() -- Line: 21; upvalues: u6 (val)
            return function() -- Line: 22; upvalues: u6 (upval)
                u6.destroy()
            end
        end,
        v1
    )

    return u6
end