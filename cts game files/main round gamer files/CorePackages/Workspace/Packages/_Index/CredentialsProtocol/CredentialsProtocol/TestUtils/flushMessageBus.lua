-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.TestUtils.flushMessageBus
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("CredentialsProtocol")).Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local u10 = {}
u10.mid = MessageBus.getMessageId("CredentialsProtocolTest", "flush")

function u10.validateParams() -- Line: 8
    return true
end

return function() -- Line: 15; upvalues: MessageBus (val), u10 (val)
    local BindableEvent = Instance.new("BindableEvent")
    local v1 = MessageBus.Subscriber.new()

    v1:subscribe(
        u10,
        function() -- Line: 18; upvalues: BindableEvent (val)
            BindableEvent:Fire()
        end,
        false
    )

    MessageBus.publish(
        u10,
        {}
    )

    BindableEvent.Event:Wait()
    v1:unsubscribeFromAllMessages()
    BindableEvent:Destroy()
end