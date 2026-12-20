-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.clampOverlayPosition
-- Decompile time: 2.49 ms

local function clampAxis(a1, a2, a3, a4) -- Line: 1; types: a1: number, a2: number, a3: number, a4: number
    if not (a3 <= 0) and not (a4 <= 0) then
        local v1 = a2 + a4 / 2
        local v2 = a2 + a3 - a4 / 2

        if v2 < v1 then
            return a2 + a3 / 2
        end

        return (math.clamp(a1, v1, v2))
    end

    return a1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 16
    -- types: a1: Vector2, a2: userdata, a3: userdata, a4: userdata?, a5: userdata?
    if not (a2.X <= 0) and not (a2.Y <= 0) then
        local v1, v2, v3
        local zero = a4 or Vector2.zero
        local v4 = a5 or a2
        local v5 = a1.X.Scale * a2.X + a1.X.Offset
        local v6 = a1.Y.Scale * a2.Y + a1.Y.Offset
        local X = zero.X
        local X_2 = v4.X
        local X_3 = a3.X

        if X_2 <= 0 then
            v3 = v5
        elseif not (X_3 <= 0) then
            local v7 = X + X_3 / 2
            v2 = X + X_2 - X_3 / 2
            v3 = if not (v2 < v7) then math.clamp(v5, v7, v2) else X + X_2 / 2
        else
            v3 = v5
        end

        local Y = zero.Y
        local Y_2 = v4.Y
        local Y_3 = a3.Y

        if Y_2 <= 0 then
            v1 = v6
        elseif not (Y_3 <= 0) then
            v2 = Y + Y_3 / 2
            local v8 = Y + Y_2 - Y_3 / 2
            v1 = if not (v8 < v2) then math.clamp(v6, v2, v8) else Y + Y_2 / 2
        else
            v1 = v6
        end

        return UDim2.fromScale(v3 / a2.X, v1 / a2.Y)
    end

    return a1
end