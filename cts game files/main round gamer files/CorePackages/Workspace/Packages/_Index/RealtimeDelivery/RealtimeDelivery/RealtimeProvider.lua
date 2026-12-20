-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.RealtimeProvider
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("RealtimeDelivery")).Parent
local React = require(Parent.React)
local RealtimeContext = require(script.Parent.RealtimeContext)

return function(a1) -- Line: 12; upvalues: React (val), RealtimeContext (val); types: a1: table
    return React.createElement(
        RealtimeContext.Provider,
        {value = a1.realtime},
        a1.children
    )
end