-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.getVisibleTileRange
-- Decompile time: 1.48 ms

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 12
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number?, a6: number
    if not (a6 <= 0) and not (a2 <= 0) then
        local v1 = a2 + a3
        local v2 = a4 + (a5 or 0)
        local v3 = math.floor(a1 / v1)

        return (math.clamp((if not (a1 - v3 * v1 < a2) then v3 + 1 else v3) + 1, 1, a6)),
            (math.clamp(math.ceil(a1 / v1 + v2), 1, a6))
    end

    return 1, 0
end