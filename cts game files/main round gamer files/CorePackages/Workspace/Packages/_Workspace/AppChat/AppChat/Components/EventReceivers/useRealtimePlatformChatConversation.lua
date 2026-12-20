-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.useRealtimePlatformChatConversation
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local Constants = require(script.Parent.Constants)

require(script.Parent.PlatformChatConversationTypes)

return function(a1, a2)
    -- Line: 10
    -- upvalues: RealtimeDelivery (val), Constants (val)
    -- types: a1: function, a2: table
    RealtimeDelivery.useRealtimeNamespace(Constants.PlatformChatConversation.Namespace, a1, a2)
end