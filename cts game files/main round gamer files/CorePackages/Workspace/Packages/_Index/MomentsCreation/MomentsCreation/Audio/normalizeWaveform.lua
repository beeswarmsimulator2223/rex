-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.normalizeWaveform
-- Decompile time: 1.06 ms

return function(a1) -- Line: 8; types: a1: table
    local v1
    local v2 = 0
    local v3 = {}

    for i, j in a1 do
        v1 = math.abs(j)
        table.insert(v3, v1)

        v2 = math.max(v2, v1)
    end

    if v2 == 0 then
        return v3
    end

    local v4 = {}

    for k, n in v3 do
        table.insert(v4, n / v2)
    end

    return v4
end