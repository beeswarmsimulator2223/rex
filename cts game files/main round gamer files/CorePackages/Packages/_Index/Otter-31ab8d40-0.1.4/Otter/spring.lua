-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.spring
-- Decompile time: 7.97 ms

local assign = require(script.Parent.assign)
local abs = math.abs
local exp = math.exp
local sin = math.sin
local cos = math.cos
local sqrt = math.sqrt

local function step(a1, a2, a3) -- Line: 20; upvalues: exp (val), sqrt (val), cos (val), sin (val), abs (val)
    local __goalPosition_2, v1, v2, v3
    local __dampingRatio = a1.__dampingRatio
    local v4 = a1.__frequency * 2 * 3.141592653589793
    local __goalPosition = a1.__goalPosition
    local __restingVelocityLimit = a1.__restingVelocityLimit
    local __restingPositionLimit = a1.__restingPositionLimit
    local value = a2.value
    local v5 = a2.velocity or 0
    local v6 = value - __goalPosition
    local v7 = exp(-a3 * __dampingRatio * v4)

    if __dampingRatio == 1 then
        __goalPosition_2 = (v5 * a3 + v6 * (v4 * a3 + 1)) * v7 + __goalPosition
        v1 = (v5 - v4 * a3 * (v6 * v4 + v5)) * v7
    else
        local v8, v9, v10

        if not (__dampingRatio < 1) then
            v2 = sqrt(__dampingRatio * __dampingRatio - 1)
            v8 = -v4 * (__dampingRatio - v2)
            v3 = -v4 * (__dampingRatio + v2)
            v9 = (v5 - v8 * v6) / (2 * v4 * v2)
            v10 = (v6 - v9) * exp(v8 * a3)
            local v11 = v9 * exp(v3 * a3)
            __goalPosition_2 = v10 + v11 + __goalPosition
            v1 = v8 * v10 + v3 * v11
        else
            local v12
            v2 = sqrt(1 - __dampingRatio * __dampingRatio)
            v8 = cos(v4 * v2 * a3)
            v3 = sin(v4 * v2 * a3)

            if not (v2 > 0.0001) then
                v12 = a3 * v4
                v9 = v12
                    + (v12 * v12 * (v2 * v2) * (v2 * v2) / 20 - v2 * v2)
                        * (v12 * v12 * v12)
                        / 6
            else
                v9 = v3 / v2
            end

            if not (0.0001 < v4 * v2) then
                v10 = v4 * v2
                v12 = a3
                    + (a3 * a3 * (v10 * v10) * (v10 * v10) / 20 - v10 * v10)
                        * (a3 * a3 * a3)
                        / 6
            else
                v12 = v3 / (v4 * v2)
            end

            __goalPosition_2 = (v6 * (v8 + __dampingRatio * v9) + v5 * v12) * v7
                + __goalPosition
            v1 = (v5 * (v8 - v9 * __dampingRatio) - v6 * (v9 * v4)) * v7
        end
    end

    v2 = abs(__goalPosition_2 - a1.__goalPosition)
    v3 = false

    if (abs(v1)) < __restingVelocityLimit then
        v3 = v2 < __restingPositionLimit
    end

    if v3 then
        __goalPosition_2 = a1.__goalPosition
        v1 = 0
    end

    return {value = __goalPosition_2, velocity = v1, complete = v3}
end

return function(a1, a2) -- Line: 117; upvalues: assign (val), step (val)
    assert(typeof(a1) == "number")

    local v1 = {dampingRatio = 1, frequency = 1, restingVelocityLimit = 0.001, restingPositionLimit = 0.01}

    if a2 ~= nil then
        assert(typeof(a2) == "table")
        assign(v1, a2)
    end

    local dampingRatio = v1.dampingRatio
    local frequency = v1.frequency
    local restingVelocityLimit = v1.restingVelocityLimit
    local restingPositionLimit = v1.restingPositionLimit

    assert(typeof(dampingRatio) == "number")
    assert(typeof(frequency) == "number")
    assert(typeof(restingVelocityLimit) == "number")
    assert(typeof(restingPositionLimit) == "number")
    assert(restingVelocityLimit >= 0, "Expected restingVelocityLimit >= 0")
    assert(restingPositionLimit >= 0, "Expected restingPositionLimit >= 0")

    return {
        __dampingRatio = dampingRatio,
        __frequency = frequency,
        __restingVelocityLimit = restingVelocityLimit,
        __restingPositionLimit = restingPositionLimit,
        __goalPosition = a1,
        step = step,
    }
end