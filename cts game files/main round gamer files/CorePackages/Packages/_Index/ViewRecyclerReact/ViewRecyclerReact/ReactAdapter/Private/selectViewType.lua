-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.selectViewType
-- Decompile time: 1.02 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
require(ViewRecyclerReact.ReactAdapter.Private.CompositionPlacement)
require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)

local Signals = require(ViewRecyclerReact.Parent.Signals)

return function(a1, a2) -- Line: 9; upvalues: Signals (val); types: a2: function
    if type(a1) == "function" then
        return Signals.createComputed(function(a1_2) -- Line: 15; upvalues: a2 (val), a1 (val)
            return a2(a1(a1_2))
        end)
    end

    local u11 = a2(a1)

    return function(a1) -- Line: 22; upvalues: u11 (val)
        return u11
    end
end