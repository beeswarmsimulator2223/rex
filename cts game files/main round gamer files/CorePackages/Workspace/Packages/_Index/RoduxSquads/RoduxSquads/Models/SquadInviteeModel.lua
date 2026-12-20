-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Models.SquadInviteeModel
-- Decompile time: 1.55 ms

local Parent = (script:FindFirstAncestor("RoduxSquads")).Parent
local t = require(Parent.t)
local u9 = {}

function u9.new(a1) -- Line: 8; upvalues: u9 (val)
    assert((u9.isValid(a1)))

    u9.__index = u9
    setmetatable(a1, u9)

    return a1
end

function u9.mock(a1) -- Line: 20; upvalues: u9 (val)
    local v1 = a1 or {}
    return (u9.new({
        invitedAtTimestampMs = v1.invitedAtTimestampMs or 333333,
        userId = v1.userId or 11111111,
    }))
end

function u9.format(a1) -- Line: 31; upvalues: u9 (val)
    return (u9.new({invitedAtTimestampMs = a1.invitedAtTimestampMs, userId = a1.userId}))
end

u9.isValid = t.interface({invitedAtTimestampMs = t.number, userId = t.number})

return u9