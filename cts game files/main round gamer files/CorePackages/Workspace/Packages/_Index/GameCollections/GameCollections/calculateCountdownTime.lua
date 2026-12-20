-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.calculateCountdownTime
-- Decompile time: 0.54 ms

return function(a1) -- Line: 11; types: a1: number
    local v1 = a1 + 59
    local v2 = 0

    if v1 >= 86400 then
        v1 = v1 - (math.floor(v1 / 86400)) * 86400
    end

    if v1 >= 3600 then
        v1 = v1 - (math.floor(v1 / 3600)) * 3600
    end

    if v1 > 0 then
        v2 = math.floor(v1 / 60)
    end

    return {days = 0, hours = 0, minutes = v2}
end