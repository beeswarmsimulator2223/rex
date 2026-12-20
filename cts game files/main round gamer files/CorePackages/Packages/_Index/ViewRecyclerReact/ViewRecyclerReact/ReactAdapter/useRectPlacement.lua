-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.useRectPlacement
-- Decompile time: 1.43 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local React = require(ViewRecyclerReact.Parent.React)
local RectPlacement = require(ViewRecyclerReact.ReactAdapter.Private.RectPlacement)
local useRecyclingScope = require(ViewRecyclerReact.ReactAdapter.Private.useRecyclingScope)

return function(a1) -- Line: 10; upvalues: useRecyclingScope (val), React (val), RectPlacement (val)
    local useRectPlacement = useRecyclingScope("useRectPlacement")
    local u7 = React.useRef(a1)
    u7.current = a1
    local u11 = React.useState(function()
        -- Line: 14
        -- upvalues: RectPlacement (upval), useRectPlacement (val), u7 (val)
        local v1 = RectPlacement.new(
            useRectPlacement,
            function() -- Line: 15; upvalues: u7 (upval)
                return u7.current
            end
        )
        return {internal = v1, public = table.freeze({sync = v1.sync})}
    end)
    local v1 = {u11}

    React.useLayoutEffect(
        function() -- Line: 29; upvalues: u11 (val)
            return u11.internal.releaseAll
        end,
        v1
    )

    return u11.public
end