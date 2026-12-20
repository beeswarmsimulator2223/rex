-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.VirtualizedFeed.isFeedContentScrollable
-- Decompile time: 0.51 ms

return function(a1, a2, a3) -- Line: 13; types: a1: number, a2: number, a3: number
    local v1 = a2 - a3 * 2
    local v2 = false

    if a1 > 0 then
        v2 = false

        if v1 > 0 then
            v2 = v1 < a1
        end
    end

    return v2
end