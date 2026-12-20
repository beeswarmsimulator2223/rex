-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Utils.getFormatTime
-- Decompile time: 0.72 ms

return function(a1) -- Line: 1; types: a1: number
    return string.format("%01d:%02d", math.floor(a1 / 60), (math.floor(a1 % 60)))
end