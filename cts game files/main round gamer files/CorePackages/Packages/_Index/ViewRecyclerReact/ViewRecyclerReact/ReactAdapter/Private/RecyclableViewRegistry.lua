-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry
-- Decompile time: 1.43 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
require(ViewRecyclerReact.Parent.React)
require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
require(ViewRecyclerReact.Parent.Signals)

local u20 = setmetatable(
    {},
    {__mode = "k"}
)

return {
    register = function(a1, a2) -- Line: 27; upvalues: u20 (val); types: a1: function, a2: table
        u20[a1] = a2
    end,
    isRegistered = function(a1) -- Line: 31; upvalues: u20 (val)
        return u20[a1] ~= nil
    end,
    getMetadata = function(a1) -- Line: 35; upvalues: u20 (val); types: a1: function
        return u20[a1]
    end,
}