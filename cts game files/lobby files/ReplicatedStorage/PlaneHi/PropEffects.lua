-- Script path: game:GetService("ReplicatedStorage").PlaneHi.PropEffects
-- Decompile time: 2.39 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 27; upvalues: u0 (val)
    return (setmetatable(
        {config = a1},
        u0
    ))
end

function u0.GetMoments(a1, a2, a3, a4, a5, a6) -- Line: 40
    debug.profilebegin("Plane.PropEffects:GetMoments")

    local config = a1.config

    if a2 and not (a2 <= 0) then
        if config.PROP_EFFECTS_ENABLED ~= false and config.ENGINE_TYPE == "prop" then
            local PROP_DIRECTION = a6 or config.PROP_DIRECTION or 1
            local v1 = math.max(a4 or 0, 0.1)
            local v2 = config.PROP_SLIPSTREAM_REF_SPEED or 25
            local v3 = PROP_DIRECTION * (config.PROP_TORQUE_GAIN or 0.06) * a2
            local v4 = PROP_DIRECTION * (config.PROP_SLIPSTREAM_GAIN or 0.1) * a2
                * (v2 / (v2 + v1))
            v2 = PROP_DIRECTION * (config.PROP_PFACTOR_GAIN or 0.35) * a2
                * math.sin(a3 or 0)
            v1 = (config.PROP_GYRO_GAIN or 0.03) * a2 * PROP_DIRECTION
            local X = a5 and a5.X or 0
            local Y = a5 and a5.Y or 0

            debug.profileend()

            return (Vector3.new(v1 * Y, v4 + v2 - v1 * X, v3))
        end

        debug.profileend()

        return (Vector3.new(0, 0, 0))
    end

    debug.profileend()

    return (Vector3.new(0, 0, 0))
end

return u0