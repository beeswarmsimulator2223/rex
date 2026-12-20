-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.resampleWaveformPeaks
-- Decompile time: 1.15 ms

return function(a1, a2, a3, a4) -- Line: 9; types: a1: table, a2: number, a3: number, a4: number
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = #a1
    local v7, v8, v9, v10 = a3, a2, a1, a4

    for i = 1, a2 do
        v4 = v7

        if v6 > 0 then
            v1 = math.floor((i - 1) / v8 * v6) + 1
            v3 = i / v8 * v6
            v2 = 0

            for j = v1, (math.max(v1, (math.floor(v3)))) do
                v2 = math.max(v2, v9[j])
            end

            v4 = math.clamp(v2, v7, v10)
        end

        table.insert(v5, v4)
    end

    return v5
end