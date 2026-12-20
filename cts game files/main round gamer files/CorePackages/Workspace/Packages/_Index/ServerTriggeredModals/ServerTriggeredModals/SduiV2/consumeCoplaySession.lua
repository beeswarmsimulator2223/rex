-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.consumeCoplaySession
-- Decompile time: 1.12 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local u13 = {}
u13.mid = MessageBus.getMessageId("CoplaySession", "statusChanged")
u13.validateParams = t.strictInterface({universeId = t.string, isCoplaySession = t.boolean})

return function(a1) -- Line: 17; upvalues: MessageBus (val), u13 (val); types: a1: string
    local success, err = pcall(MessageBus.getLast, u13)

    if success and err ~= nil and err.isCoplaySession == true then
        MessageBus.publish(
            u13,
            {isCoplaySession = false, universeId = err.universeId}
        )
        return err.universeId == a1
    end

    return false
end