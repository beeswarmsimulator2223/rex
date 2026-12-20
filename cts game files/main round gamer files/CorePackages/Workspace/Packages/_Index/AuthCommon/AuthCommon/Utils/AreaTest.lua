-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.AreaTest
-- Decompile time: 0.88 ms

return {
    IsPointInRect = function(a1, a2) -- Line: 5; types: a1: Vector2
        local Min = a1.Min
        local Max = a1.Max
        local v1 = false

        if Min.X <= a2.X then
            v1 = false

            if Min.Y <= a2.Y then
                v1 = false

                if a2.X <= Max.X then
                    v1 = a2.Y <= Max.Y
                end
            end
        end

        return v1
    end,
}