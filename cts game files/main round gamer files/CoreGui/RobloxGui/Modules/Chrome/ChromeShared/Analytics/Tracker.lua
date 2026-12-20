-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Analytics.Tracker
-- Decompile time: 1.30 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 16; upvalues: u0 (val)
    return (setmetatable(
        {trackers = {}},
        u0
    ))
end

function u0.toggle(a1, a2) -- Line: 24; types: a1: table, a2: string
    a1[a2] = not a1[a2]
    return a1[a2]
end

function u0.set(a1, a2, a3) -- Line: 29; types: a1: table, a2: string
    a1.trackers[a2] = a3
end

function u0.get(a1, a2) -- Line: 33; types: a1: table, a2: string
    return a1.trackers[a2]
end

function u0.reset(a1, a2) -- Line: 37; types: a1: table, a2: string
    a1.trackers[a2] = nil
end

function u0.startTime(a1, a2) -- Line: 41; types: a1: table, a2: string
    a1.trackers[a2] = DateTime.now().UnixTimestampMillis
end

function u0.finishTime(a1, a2) -- Line: 45; types: a1: table, a2: string
    if not a1.trackers[a2] then
        return 0
    end

    local v1 = DateTime.now().UnixTimestampMillis - a1.trackers[a2]
    a1.trackers[a2] = 0

    return v1
end

return u0