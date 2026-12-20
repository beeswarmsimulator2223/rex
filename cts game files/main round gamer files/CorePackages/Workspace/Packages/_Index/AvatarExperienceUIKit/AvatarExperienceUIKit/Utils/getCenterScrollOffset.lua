-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.getCenterScrollOffset
-- Decompile time: 0.48 ms

return function(a1, a2, a3, a4) -- Line: 15; types: a1: number, a2: number, a3: number, a4: number
    if a4 <= 0 then
        return nil
    end

    local v1 = math.max(0, a1 + a2 * 0.5 - a4 * 0.5)

    if (math.abs(v1 - a3)) < 1 then
        return nil
    end

    return v1
end