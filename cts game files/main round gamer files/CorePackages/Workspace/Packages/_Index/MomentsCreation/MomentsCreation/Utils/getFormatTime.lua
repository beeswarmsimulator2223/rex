-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.getFormatTime
-- Decompile time: 0.48 ms

return function(a1) -- Line: 7; types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    return string.format("%d:%02d", math.floor(v1 / 60), v1 % 60)
end