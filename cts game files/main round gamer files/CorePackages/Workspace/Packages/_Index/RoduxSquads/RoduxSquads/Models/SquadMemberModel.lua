-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Models.SquadMemberModel
-- Decompile time: 1.15 ms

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
    return (u9.new({userId = v1.userId or 1234, partyVoiceEligible = v1.partyVoiceEligible or false}))
end

function u9.format(a1) -- Line: 31; upvalues: u9 (val)
    return (u9.new({userId = a1.userId, partyVoiceEligible = a1.partyVoiceEligible}))
end

u9.isValid = t.interface({userId = t.number, partyVoiceEligible = t.optional(t.boolean)})

return u9