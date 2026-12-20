-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.getIsInstanceVisible
-- Decompile time: 4.19 ms

return function(a1, a2, a3) -- Line: 1; types: a1: userdata?, a3: number
    if not a1 then
        return false
    end

    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local AbsolutePosition = a1.AbsolutePosition
        local v1 = AbsolutePosition + AbsoluteSize
        local v2 = math.max(AbsolutePosition.X, a2.min.X)
        local v3 = math.min(v1.X, a2.max.X) - v2

        if v3 <= 0 then
            return false
        end

        local v4 = math.max(AbsolutePosition.Y, a2.min.Y)
        local v5 = math.min(v1.Y, a2.max.Y) - v4

        if v5 <= 0 then
            return false
        end

        local v6 = v3 * v5
        local v7 = AbsoluteSize.X * AbsoluteSize.Y

        return a3 <= v6 * 100 / v7
    end

    return false
end