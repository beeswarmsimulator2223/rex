-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.computeSeekFraction
-- Decompile time: 0.40 ms

return function(a1, a2, a3) -- Line: 8; types: a1: number, a2: number, a3: number
    if a3 <= 0 then
        return 0
    end

    return (math.clamp((a1 - a2) / a3, 0, 1))
end