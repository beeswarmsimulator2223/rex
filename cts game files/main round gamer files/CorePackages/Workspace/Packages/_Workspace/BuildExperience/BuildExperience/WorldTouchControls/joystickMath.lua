-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.WorldTouchControls.joystickMath
-- Decompile time: 1.64 ms

return {
    getMoveVector = function(a1, a2, a3, a4) -- Line: 3; types: a1: userdata, a2: userdata, a3: number, a4: number
        if a3 <= 0 then
            return Vector2.zero
        end

        local v1 = a2 - a1
        local Magnitude = v1.Magnitude
        local v2 = a3 * math.clamp(a4, 0, 0.99)

        if Magnitude <= v2 then
            return Vector2.zero
        end

        local v3 = math.min(1, (Magnitude - v2) / (a3 - v2))
        local v4 = v1 / Magnitude

        return Vector2.new(v4.X, -v4.Y) * v3
    end,
    getKnobOffset = function(a1, a2, a3) -- Line: 18; types: a1: userdata, a2: userdata, a3: number
        local v1 = a2 - a1
        local Magnitude = v1.Magnitude

        if not (Magnitude <= a3) and Magnitude ~= 0 then
            return v1 * (a3 / Magnitude)
        end

        return v1
    end,
    combineMove = function(a1, a2) -- Line: 27; types: a1: userdata, a2: userdata
        local v1 = a1 + a2

        if 1 < v1.Magnitude then
            return v1.Unit
        end

        return v1
    end,
}