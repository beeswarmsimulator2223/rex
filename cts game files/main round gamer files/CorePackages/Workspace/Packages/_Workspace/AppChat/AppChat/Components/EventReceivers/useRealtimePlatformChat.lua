-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.useRealtimePlatformChat
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local RealtimeDelivery = require(Parent.RealtimeDelivery)

require(script.Parent.CommunicationChannelsTypes)

return function(a1, a2) -- Line: 8; upvalues: RealtimeDelivery (val); types: a1: function, a2: table
    RealtimeDelivery.useRealtimeNamespace(
        "CommunicationChannels",
        function(a1_2) -- Line: 9; upvalues: a1 (val)
            if a1_2.ChannelVertical == "PlatformChat" then
                a1(a1_2)
            end
        end,
        a2
    )
end