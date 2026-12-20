-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PrefetchProtocol.PrefetchProtocol.PrefetchProtocol
-- Decompile time: 1.62 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)

require(script.Parent.PrefetchProtocolTypes)

local u15 = {}
u15.POP_GUID_DESCRIPTOR = {
    fid = MessageBus.getMessageId("Prefetch", "popPendingPrefetchGuid"),
    validateParams = t.table,
}
u15.__index = u15

function u15.new(a1) -- Line: 31; upvalues: MessageBus (val), u15 (val)
    local v1 = {messageBus = a1 or MessageBus}
    setmetatable(v1, u15)

    return v1
end

function u15.popPendingPrefetchGuid(a1) -- Line: 39
    return a1.messageBus.call(
        a1.POP_GUID_DESCRIPTOR,
        {}
    )
end

u15.default = u15.new()

return u15