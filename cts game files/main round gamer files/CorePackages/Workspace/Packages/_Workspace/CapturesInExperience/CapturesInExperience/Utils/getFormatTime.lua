-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getFormatTime
-- Decompile time: 0.56 ms

return function(a1) -- Line: 1; types: a1: number
    return string.format("%01d:%02d", math.floor(a1 / 60), (math.floor(a1 % 60)))
end