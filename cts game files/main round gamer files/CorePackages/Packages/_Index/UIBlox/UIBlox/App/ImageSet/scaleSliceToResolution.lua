-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.ImageSet.scaleSliceToResolution
-- Decompile time: 0.43 ms

return function(a1, a2) -- Line: 10
    if a1.SliceCenter then
        local v1 = a1.SliceCenter.Min * a2
        local v2 = a1.SliceCenter.Max * a2
        a1.SliceCenter = Rect.new(v1, v2)
        a1.SliceScale = (a1.SliceScale or 1) / a2
    end

    return a1
end