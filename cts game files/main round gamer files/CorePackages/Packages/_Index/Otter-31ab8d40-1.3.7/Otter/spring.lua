-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.spring
-- Decompile time: 8.34 ms

local Parent_2 = script.Parent.Parent
local assign = require(Parent_2.Collections).Object.assign

require(script.Parent.types)

local abs = math.abs
local exp = math.exp
local sin = math.sin
local cos = math.cos
local sqrt = math.sqrt

local function translateParameters(a1, a2, a3)
    -- Line: 54
    -- upvalues: sqrt (val)
    -- types: a1: number, a2: number, a3: number
    return a1 / (sqrt(a3 * a2) * 2), sqrt(a2 / a3) / 2 / 3.141592653589793
end

return function(a1, a2)
    -- Line: 60
    -- upvalues: assign (val), sqrt (val), exp (val), cos (val), sin (val), abs (val)
    -- types: a1: number
    local dampingRatio, frequency
    local v1 = {dampingRatio = 1, frequency = 1, restingVelocityLimit = 0.001, restingPositionLimit = 0.01}

    if a2 ~= nil then
        assign(v1, a2)
    end

    local restingVelocityLimit = v1.restingVelocityLimit
    local restingPositionLimit = v1.restingPositionLimit
    local damping = v1.damping
    local stiffness = v1.stiffness
    local mass = v1.mass

    if typeof(damping) ~= "number" or typeof(stiffness) ~= "number" or typeof(mass) ~= "number" then
        dampingRatio = v1.dampingRatio
        frequency = v1.frequency
    else
        local v2 = mass * stiffness
        local v3 = damping / (sqrt(v2) * 2)
        local v4 = stiffness / mass
        dampingRatio = v3
        frequency = sqrt(v4) / 2 / 3.141592653589793
    end

    local u42 = dampingRatio
    local u45 = frequency * 2 * 3.141592653589793

    assert(restingVelocityLimit >= 0, "Expected restingVelocityLimit >= 0")
    assert(restingPositionLimit >= 0, "Expected restingPositionLimit >= 0")

    return {
        step = function(a1_2, a2)
            -- Line: 97
            -- upvalues: a1 (val), u42 (val), u45 (val), exp (upval), sqrt (upval), cos (upval), sin (upval), a1 (val)
            -- upvalues: abs (upval), restingVelocityLimit (val), restingPositionLimit (val)
            -- types: a2: number
            local v1, v2, v3, v4
            local value = a1_2.value
            local v5 = a1_2.velocity or 0
            local v6 = value - a1
            local v7 = -a2 * u42 * u45
            local v8 = exp(v7)

            if u42 == 1 then
                v7 = (v5 * a2 + v6 * (u45 * a2 + 1)) * v8 + a1
                v2 = (v5 - u45 * a2 * (v6 * u45 + v5)) * v8
            else
                local v9, v10, v11

                if not (u42 < 1) then
                    v4 = u42 * u42 - 1
                    v3 = sqrt(v4)
                    v4 = -u45 * (u42 - v3)
                    v1 = -u45 * (u42 + v3)
                    v9 = (v5 - v4 * v6) / (2 * u45 * v3)
                    v10 = v6 - v9
                    local v12 = v4 * a2
                    v11 = v10 * exp(v12)
                    local v13 = v1 * a2
                    local v14 = v9 * exp(v13)
                    v7 = v11 + v14 + a1
                    v2 = v4 * v11 + v1 * v14
                else
                    v4 = 1 - u42 * u42
                    v3 = sqrt(v4)
                    v1 = u45 * v3 * a2
                    v4 = cos(v1)
                    v9 = u45 * v3 * a2
                    v1 = sin(v9)

                    if not (v3 > 0.0001) then
                        v10 = a2 * u45
                        v9 = v10
                            + (v10 * v10 * (v3 * v3) * (v3 * v3) / 20 - v3 * v3)
                                * (v10 * v10 * v10)
                                / 6
                    else
                        v9 = v1 / v3
                    end

                    v11 = u45 * v3

                    if not (v11 > 0.0001) then
                        v11 = u45 * v3
                        v10 = a2
                            + (a2 * a2 * (v11 * v11) * (v11 * v11) / 20 - v11 * v11)
                                * (a2 * a2 * a2)
                                / 6
                    else
                        v10 = v1 / (u45 * v3)
                    end

                    v7 = (v6 * (v4 + u42 * v9) + v5 * v10) * v8 + a1
                    v2 = (v5 * (v4 - v9 * u42) - v6 * (v9 * u45)) * v8
                end
            end

            v4 = v7 - a1
            v3 = abs(v4)
            v1 = false

            if (abs(v2)) < restingVelocityLimit then
                v1 = v3 < restingPositionLimit
            end

            if v1 then
                v7 = a1
                v2 = 0
            end

            return {value = v7, velocity = v2, complete = v1}
        end,
        startingValue = if not a2 then nil else a2.startingValue,
    }
end