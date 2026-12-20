-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.isCircleContainedInGuiObject
-- Decompile time: 2.75 ms

return function(a1, a2, a3) -- Line: 3; types: a1: userdata, a2: number, a3: userdata
    local v1 = 0.5 * a3.AbsoluteSize
    local v2 = a1 - (a3.AbsolutePosition + v1)
    local Magnitude = v2.Magnitude
    local v3 = (math.atan2(v2.Y, v2.X)) - math.rad(a3.AbsoluteRotation)
    v2 = Magnitude * Vector2.new(math.cos(v3), (math.sin(v3)))
    local v4 = false

    if -v1.X <= v2.X - a2 then
        v4 = false
        local X_2 = v1.X

        if v2.X + a2 <= X_2 then
            v4 = false

            if -v1.Y <= v2.Y - a2 then
                local Y_2 = v1.Y
                v4 = v2.Y + a2 <= Y_2
            end
        end
    end

    return v4
end