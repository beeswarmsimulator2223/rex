-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery.useRealtimeConnectionState
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("RealtimeDelivery")).Parent
local React = require(Parent.React)
local useRobloxEventReceiver = require(script.Parent.useRobloxEventReceiver)

return function() -- Line: 7; upvalues: useRobloxEventReceiver (val), React (val)
    local u1 = useRobloxEventReceiver()
    local v1, u6 = React.useState(Enum.ConnectionState.Connected)
    local v2 = {u1}

    React.useEffect(
        function() -- Line: 11; upvalues: u1 (val), u6 (val)
            local u5 = u1:observeEvent(
                "signalR",
                function(a1) -- Line: 12; upvalues: u6 (upval)
                    u6(a1)
                end
            )
            return function() -- Line: 16; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v2
    )

    return v1
end