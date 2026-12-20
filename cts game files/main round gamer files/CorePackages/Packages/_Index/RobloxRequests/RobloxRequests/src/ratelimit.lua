-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.ratelimit
-- Decompile time: 2.56 ms

local u0 = {}
u0.__index = u0

local function log(a1) -- Line: 13
    return a1
end

if not u0.ratelimit then
    u0.ratelimit = {}
end

function u0.get(a1, a2, a3) -- Line: 22; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )

    if not u0.ratelimit[a1] then
        u0.ratelimit[a1] = {}
        local v2 = u0.ratelimit[a1]
        v2.windows = {}
    end

    u0.ratelimit[a1].window_size = a3
    u0.ratelimit[a1].rate = a2
    v1.id = a1
    v1.window_size = u0.ratelimit[a1].window_size
    v1.rate = u0.ratelimit[a1].rate
    local id = v1.id

    return v1
end

function u0:window() -- Line: 44
    return (math.floor((tick()) / self.window_size))
end

function u0:progress() -- Line: 48
    return tick() % self.window_size / self.window_size
end

function u0:increment() -- Line: 54; upvalues: u0 (val)
    local v1 = self:window()

    if not u0.ratelimit[self.id].windows[v1] then
        u0.ratelimit[self.id].windows[v1] = 0
    end

    u0.ratelimit[self.id].windows[v1] = u0.ratelimit[self.id].windows[v1] + 1

    return u0.ratelimit[self.id].windows[v1]
end

function u0:weighted(a2) -- Line: 70; upvalues: u0 (val)
    local v1 = self:progress()
    local v2 = self:window()
    local v3 = (u0.ratelimit[self.id].windows[v2] or 0) + (a2 or 0)
    local v4 = u0.ratelimit[self.id].windows[v2 - 1]

    return v3 * v1 + (v4 or 0) * (1 - v1)
end

function u0.consumption(a1) -- Line: 84
    return (a1:weighted()) / a1.rate
end

function u0.request(a1) -- Line: 90
    if a1.rate < (a1:weighted(1)) then
        return false
    end

    a1:increment()

    return true
end

return u0