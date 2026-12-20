-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.RateLimiter
-- Decompile time: 2.16 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local t = require(CorePackages.Packages.t)
local u19 = t.strictInterface({period = t.number, threshold = t.number, processInterval = t.number})
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 16; upvalues: u19 (val), u20 (val)
    assert((u19(a1)))
    return (setmetatable(
        {
            _lastProcessed = 0,
            _period = a1.period,
            _threshold = a1.threshold,
            _processInterval = a1.processInterval,
            _counts = {},
            _lastOccurrences = {},
        },
        u20
    ))
end

function u20.increment(a1, a2, a3) -- Line: 29
    local v1 = a3 or os.clock()
    a1._lastOccurrences[a2] = v1

    if a1._counts[a2] == nil then
        a1._counts[a2] = 1
        return
    end

    local _counts = a1._counts
    _counts[a2] = _counts[a2] + 1
end

function u20.isRateLimited(a1, a2) -- Line: 40
    local v1 = a1._counts[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = a1._threshold < v1
    end

    return v2
end

function u20.startDecrementClock(a1) -- Line: 45; upvalues: RunService (val)
    a1._decrementConnection = RunService.Heartbeat:Connect(function() -- Line: 46; upvalues: a1 (val)
        a1:stepDecrementClock((os.clock()))
    end)
end

function u20:stepDecrementClock(a2) -- Line: 51
    if self._processInterval < a2 - self._lastProcessed then
        local _counts

        for k, v in pairs(self._lastOccurrences) do
            if self._period < a2 - v then
                _counts = self._counts
                _counts[k] = _counts[k] - 1

                if self._counts[k] <= 0 then
                    self._counts[k] = nil
                    self._lastOccurrences[k] = nil
                end
            end
        end

        self._lastProcessed = a2
    end
end

return u20