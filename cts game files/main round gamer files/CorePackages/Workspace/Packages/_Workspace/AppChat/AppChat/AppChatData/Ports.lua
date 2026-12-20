-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Ports
-- Decompile time: 1.14 ms

local NotificationService = game:GetService("NotificationService")
local Parent = (script:FindFirstAncestor("AppChat")).Parent
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver
local createHttpPort = require(script.createHttpPort)
local createRealtimePort = require(script.createRealtimePort)

return {
    current = {
        http = createHttpPort(nil),
        realtime = createRealtimePort(function() -- Line: 23; upvalues: RobloxEventReceiver (val), NotificationService (val)
            return RobloxEventReceiver.new(NotificationService)
        end),
    },
}