-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.TextOverlayPreviewGestureUtils
-- Decompile time: 1.54 ms

return {
    getTouchLineAngleDegrees = function(a1) -- Line: 14; types: a1: table
        if #a1 < 2 then
            return nil
        end

        local v1 = a1[2] - a1[1]

        return (math.deg((math.atan2(v1.Y, v1.X))))
    end,
    getTouchRotationStepDegrees = function(a1, a2) -- Line: 26; types: a1: number, a2: number
        return (a2 - a1 + 90) % 180 - 90
    end,
    touchGestureStartsOnOverlay = function(a1, a2, a3) -- Line: 34; types: a1: table, a2: userdata, a3: userdata
        if #a1 < 2 then
            return false
        end

        local v1 = (a1[1] + a1[2]) / 2
        local v2 = false
        local X = v1.X

        if a2.X - 64 <= X then
            v2 = false

            if v1.X <= a2.X + a3.X + 64 then
                v2 = false
                local Y = v1.Y

                if a2.Y - 64 <= Y then
                    v2 = v1.Y <= a2.Y + a3.Y + 64
                end
            end
        end

        return v2
    end,
}