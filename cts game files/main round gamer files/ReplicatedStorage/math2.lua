-- Script path: game:GetService("ReplicatedStorage").math2
-- Decompile time: 56.42 ms

return {
    MtoUnits = 4,
    UnitstoKMH = 0.9,
    RPMtoRads = 0.10472,
    RadstoRPM = 9.54927425515661,
    NtoForce = 4,
    NmtoTorque = 16,
    PSItokPa = 6.89476,
    PSItoPa = 6894.76,
    GetPointVelocity = function(a1, a2, a3, a4) -- Line: 15
        return a3 + a4:Cross(a1 - a2)
    end,
    GetRotVelocityFromPoint = function(a1, a2, a3) -- Line: 19
        local v1 = Vector3.new(a2 - a1)
        return Vector3.new(1 / v1.X, 1 / v1.Y, 1 / v1.Z):Cross(a3)
    end,
    ClampVector3 = function(a1, a2) -- Line: 26
        local v1 = 0 < a1.Magnitude and a1.Unit * math.min(a1.Magnitude, a2)
            or Vector3.new(0, 0, 0)
        return v1, a1 - v1
    end,
    GetPointTorque = function(a1, a2, a3) -- Line: 31
        return (a2 - a1):Cross(a3)
    end,
    GetPointForce = function(a1, a2, a3) -- Line: 35
        return (a2 - a1):Cross(a3)
    end,
    Ease = function(a1, a2, a3, a4, a5) -- Line: 39
        local u7 = if a4 ~= "In" then -1 else 1
        local v1 = {
            Linear = function() -- Line: 45; upvalues: a1 (val), a2 (val), u7 (val), a3 (val)
                return (math.clamp(((a1 - a2) * u7 + a3 * 0.5) / a3, 0, 1))
            end,
            Cosine = function() -- Line: 48; upvalues: a1 (val), a2 (val), u7 (val), a3 (val)
                return (math.sin((math.clamp(((a1 - a2) * u7 + a3 * 0.5) / a3, 0, 1)) * 3.141592653589793 * 0.5))
            end,
        }

        return v1[a5 or "Linear"]()
    end,
}