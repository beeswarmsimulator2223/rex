-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useRobloxEventReceiver
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("RealtimeDelivery")).Parent
local React = require(Parent.React)
local RealtimeContext = require(script.Parent.RealtimeContext)

return function() -- Line: 7; upvalues: React (val), RealtimeContext (val)
    return React.useContext(RealtimeContext)
end