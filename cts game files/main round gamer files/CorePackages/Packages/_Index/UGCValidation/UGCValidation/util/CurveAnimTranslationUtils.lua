-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CurveAnimTranslationUtils
-- Decompile time: 1.84 ms

return {
    translationExceedsThreshold = function(a1, a2) -- Line: 3; types: a1: userdata, a2: number
        local Position = a1:FindFirstChild("Position")

        if Position and Position:IsA("Vector3Curve") then
            local Magnitude, ValueAtTime_2, v1
            local ValueAtTime = Position:GetValueAtTime(0)
            local v2 = Vector3.new((unpack(ValueAtTime)))
            local v3 = {}
            local v4 = {"X", "Y", "Z"}
            local v5 = nil
            local v6 = nil

            for i, j in v4, v5, v6 do
                v1 = Position:FindFirstChild(j)

                if v1 and v1:IsA("FloatCurve") then
                    for k, n in v1:GetKeys() do
                        table.insert(v3, n.Time)
                    end
                end
            end

            v4 = 0

            for m, i5 in v3 do
                ValueAtTime_2 = Position:GetValueAtTime(i5)
                Magnitude = (Vector3.new((unpack(ValueAtTime_2))) - v2).Magnitude

                if v4 < Magnitude then
                    v4 = Magnitude
                end
            end

            return a2 < v4, v4
        end

        return false, 0
    end,
}