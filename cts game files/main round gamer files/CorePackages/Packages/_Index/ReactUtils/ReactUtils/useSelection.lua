-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useSelection
-- Decompile time: 0.91 ms

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local Parent = ReactUtils.Parent
local React = require(Parent.React)
local useEventConnection = require(ReactUtils.useEventConnection)

return function(a1) -- Line: 9; upvalues: React (val), useEventConnection (val)
    local Selection = a1

    if not Selection then
        Selection = game:GetService("Selection")
    end

    local v1, u12 = React.useState(function() -- Line: 12; upvalues: Selection (val)
        return Selection:Get()
    end)
    useEventConnection(
        Selection.SelectionChanged,
        function() -- Line: 16; upvalues: u12 (val), Selection (val)
            u12(Selection:Get())
        end,
        {}
    )

    return v1
end