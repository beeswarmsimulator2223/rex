-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.TokenBucketRateLimiter
-- Decompile time: 3.35 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 36; upvalues: u0 (val); types: a1: table
    local v1 = setmetatable(
        {},
        u0
    )
    v1.maxTokens = a1.maxTokens
    v1.refillRate = a1.refillRate
    v1.refillIntervalSeconds = a1.refillIntervalSeconds
    local initialTokens = a1.initialTokens or a1.maxTokens
    v1.currentTokens = initialTokens
    v1.lastRefillTime = tick()

    if v1.maxTokens < v1.currentTokens then
        v1.currentTokens = v1.maxTokens
    end

    return v1
end

function u0:refill() -- Line: 58
    local v1 = tick()
    local v2 = v1 - self.lastRefillTime

    if v2 < 0 then
        self.lastRefillTime = v1
        return
    end

    local v3 = math.floor(v2 / self.refillIntervalSeconds)

    if v3 > 0 then
        self.currentTokens = math.min(self.maxTokens, self.currentTokens + v3 * self.refillRate)
        self.lastRefillTime = self.lastRefillTime + v3 * self.refillIntervalSeconds
    end
end

function u0.consume(a1, a2) -- Line: 93; types: a1: table, a2: number?
    local v1 = a2 or 1
    a1:refill()

    if not (v1 <= a1.currentTokens) then
        return false
    end

    a1.currentTokens = a1.currentTokens - v1

    return true
end

function u0:getAvailableTokens() -- Line: 113
    self:refill()
    return self.currentTokens
end

function u0.getMaxTokens(a1) -- Line: 123
    return a1.maxTokens
end

function u0.hasTokensAvailable(a1) -- Line: 132
    return 0 < (a1:getAvailableTokens())
end

function u0.reset(a1) -- Line: 139
    a1.currentTokens = a1.maxTokens
    a1.lastRefillTime = tick()
end

function u0.toString(a1) -- Line: 149
    a1:refill()
    return string.format("TokenBucketRateLimiter{tokens=%d/%d, refillRate=%d/%ds, nextRefillIn=%.1fs}", a1.currentTokens, a1.maxTokens, a1.refillRate, a1.refillIntervalSeconds, a1.refillIntervalSeconds - (tick() - a1.lastRefillTime) % a1.refillIntervalSeconds)
end

return u0