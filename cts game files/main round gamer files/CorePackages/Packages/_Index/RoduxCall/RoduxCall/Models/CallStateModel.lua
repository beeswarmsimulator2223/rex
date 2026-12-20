-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Models.CallStateModel
-- Decompile time: 2.54 ms

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local Status = require(RoduxCall.Enums).Status
local t = require(Parent.t)
local u13 = {}

function u13.new(a1) -- Line: 10; upvalues: u13 (val)
    assert((u13.isValid(a1)))

    u13.__index = u13
    setmetatable(a1, u13)

    return a1
end

function u13.mock(a1) -- Line: 22; upvalues: u13 (val), Status (val)
    local v1 = a1 or {}
    local new = u13.new
    local v2 = {}
    local status = v1.status or Status.Active
    v2.status = status
    v2.callerId = v1.callerId or 123
    v2.calleeId = v1.calleeId or 456
    v2.placeId = v1.placeId or 789
    v2.reservedServerAccessCode = v1.reservedServerAccessCode or nil
    v2.callId = v1.callId or nil
    v2.callerCombinedName = v1.callerCombinedName or nil
    v2.calleeCombinedName = v1.calleeCombinedName or nil
    v2.instanceId = v1.instanceId or nil
    v2.createdUtc = v1.createdUtc or 0
    v2.activeUtc = v1.activeUtc or 0

    return (new(v2))
end

function u13.format(a1) -- Line: 42; upvalues: u13 (val)
    return (u13.new({
        status = a1.status,
        callerId = a1.callerId,
        calleeId = a1.calleeId,
        placeId = a1.placeId,
        reservedServerAccessCode = a1.reservedServerAccessCode,
        callId = a1.callId,
        callerCombinedName = a1.callerCombinedName,
        calleeCombinedName = a1.calleeCombinedName,
        instanceId = a1.instanceId,
        createdUtc = a1.createdUtc,
        activeUtc = a1.activeUtc,
    }))
end

u13.isValid = t.strictInterface({
    status = t.string,
    callerId = t.optional(t.number),
    calleeId = t.optional(t.number),
    placeId = t.optional(t.number),
    reservedServerAccessCode = t.optional(t.string),
    callId = t.optional(t.string),
    callerCombinedName = t.optional(t.string),
    calleeCombinedName = t.optional(t.string),
    instanceId = t.optional(t.string),
    createdUtc = t.optional(t.number),
    activeUtc = t.optional(t.number),
})

return u13