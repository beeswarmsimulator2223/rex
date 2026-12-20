-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.createRecyclableComponent
-- Decompile time: 1.49 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local SignalsReact = require(ViewRecyclerReact.Parent.SignalsReact)
local createRecyclableView = require(ViewRecyclerReact.ReactAdapter.createRecyclableView)

return function(a1, a2)
    -- Line: 13
    -- upvalues: SignalsReact (val), React (val), RecyclableViewReadiness (val), createRecyclableView (val)
    -- types: a1: function
    local u6 = type(a1) == "function"
    local v1 = table.clone(
        a2 or {}
    )

    if v1.readiness == nil then
        v1.readiness = RecyclableViewReadiness.ReadyOnCommit
    end

    return createRecyclableView(
        function(a1_2) -- Line: 19; upvalues: SignalsReact (upval), u6 (val), a1 (val), React (upval)
            local v1 = SignalsReact.useSignalState(a1_2.itemSignal)
            assert(type(v1) == "table", "createRecyclableComponent: the item must be a props table; use createRecyclableView for other item values")

            local v2 = table.clone(v1)
            v2.pending = a1_2.pending

            if u6 then
                return a1(v2)
            end

            return React.createElement(a1, v2)
        end,
        v1
    )
end