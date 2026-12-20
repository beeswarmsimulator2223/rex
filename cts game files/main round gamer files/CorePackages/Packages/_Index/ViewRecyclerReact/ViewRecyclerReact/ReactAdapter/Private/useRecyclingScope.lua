-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.useRecyclingScope
-- Decompile time: 1.08 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local React = require(ViewRecyclerReact.Parent.React)
local RecyclingScopeContext = require(script.Parent.RecyclingScopeContext)

return function(a1) -- Line: 7; upvalues: React (val), RecyclingScopeContext (val); types: a1: string
    local u4 = React.useContext(RecyclingScopeContext)
    local v1 = ("%* requires a RecyclingScope"):format(a1)

    assert(u4 ~= nil, v1)

    local v2 = React.useState(function() -- Line: 10; upvalues: u4 (val)
        return u4.getScope()
    end)
    local v3 = {u4}

    React.useEffect(
        function() -- Line: 13; upvalues: u4 (val)
            return u4.registerConsumer()
        end,
        v3
    )

    return v2
end