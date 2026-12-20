-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.getRevealScrollOffset
-- Decompile time: 1.05 ms

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 18
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    if a4 <= 0 then
        return nil
    end

    local v1 = math.clamp(a6, 0, (math.max(0, (a4 - a2) * 0.5)))
    local v2 = math.max(0, a5 - a4)
    local v3 = a3

    if not (a1 - v1 < a3) then
        local v4 = a1 + a2 + v1

        if a3 + a4 < v4 then
            v3 = a1 + a2 + v1 - a4
        end
    else
        v3 = a1 - v1
    end

    v3 = math.clamp(v3, 0, v2)

    if (math.abs(v3 - a3)) < 1 then
        return nil
    end

    return v3
end