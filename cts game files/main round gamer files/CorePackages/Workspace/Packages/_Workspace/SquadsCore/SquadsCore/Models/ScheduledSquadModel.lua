-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Models.ScheduledSquadModel
-- Decompile time: 2.95 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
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
    local new = u9.new
    local v2 = {
        createdAtTime = v1.createdAtTime or "2025-07-02T18:00:00Z",
        initiatorId = v1.initiatorId or 54321,
        parentChannelId = v1.parentChannelId or "23456",
        scheduledGroupUpId = v1.scheduledGroupUpId or 12345,
        startTime = v1.startTime or "2500-07-02T18:00:00Z",
    }
    local subscribers = v1.subscribers or {{userId = 12345}}
    v2.subscribers = subscribers
    v2.title = v1.title or "Cool Test Scheduled Party"
    v2.updatedAtTime = v1.updatedAtTime or "2025-07-02T18:00:00Z"

    return (new(v2))
end

function u9.format(a1) -- Line: 37; upvalues: u9 (val)
    return (u9.new({
        createdAtTime = a1.scheduledGroupUp.createdAtTime,
        initiatorId = a1.scheduledGroupUp.initiatorId,
        parentChannelId = a1.scheduledGroupUp.parentChannelId,
        scheduledGroupUpId = a1.scheduledGroupUp.scheduledGroupUpId,
        startTime = a1.scheduledGroupUp.startTime,
        subscribers = a1.scheduledGroupUp.subscribers,
        title = a1.scheduledGroupUp.title,
        updatedAtTime = a1.scheduledGroupUp.updatedAtTime,
    }))
end

u9.isValid = t.strictInterface({
    createdAtTime = t.string,
    initiatorId = t.number,
    parentChannelId = t.string,
    scheduledGroupUpId = t.number,
    startTime = t.string,
    subscribers = t.array(
        t.strictInterface({userId = t.number})
    ),
    title = t.string,
    updatedAtTime = t.string,
})

return u9