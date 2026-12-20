-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.isShopInstanceVisible
-- Decompile time: 0.96 ms

return function(a1, a2) -- Line: 6; types: a1: userdata, a2: table
    local v1 = a2.max - a2.min

    if not (v1.X <= 0) and not (v1.Y <= 0) then
        local v2 = a1.AbsolutePosition + a1.AbsoluteSize / 2
        local v3 = false

        if a2.min.X < v2.X then
            v3 = v2.X < a2.max.X
        end

        local v4 = false

        if a2.min.Y < v2.Y then
            v4 = v2.Y < a2.max.Y
        end

        return v3 and v4
    end

    return false
end