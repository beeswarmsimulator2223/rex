-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PressCaptureUtils
-- Decompile time: 0.77 ms

return {
    isPointInsideBounds = function(a1, a2, a3) -- Line: 1; types: a1: userdata, a2: userdata, a3: userdata
        local v1 = false

        if a2.X <= a1.X then
            v1 = false

            if a1.X <= a2.X + a3.X then
                v1 = false

                if a2.Y <= a1.Y then
                    v1 = a1.Y <= a2.Y + a3.Y
                end
            end
        end

        return v1
    end,
    getInputPosition = function(a1) -- Line: 8; types: a1: userdata
        return Vector2.new(a1.Position.X, a1.Position.Y)
    end,
    isPressInput = function(a1) -- Line: 12; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end,
}