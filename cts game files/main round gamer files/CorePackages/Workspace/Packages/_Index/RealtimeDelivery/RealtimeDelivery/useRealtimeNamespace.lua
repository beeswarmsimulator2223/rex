-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useRealtimeNamespace
-- Decompile time: 1.70 ms

local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local Parent = RealtimeDelivery.Parent
local List = require(Parent.Cryo).List
local React = require(Parent.React)

require(RealtimeDelivery.RealtimeTypes)

local useRobloxEventReceiver = require(script.Parent.useRobloxEventReceiver)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: useRobloxEventReceiver (val), React (val), List (val)
    -- types: a1: string, a2: function, a3: table
    local u4 = useRobloxEventReceiver()
    local v1 = {a1, u4}

    React.useEffect(
        function() -- Line: 14; upvalues: u4 (val), a1 (val), a2 (val)
            local u5 = u4:observeEvent(a1, a2)
            return function() -- Line: 17; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        List.join(v1, a3)
    )
end