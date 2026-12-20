-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.getScale
-- Decompile time: 0.81 ms

return function(a1, a2, a3) -- Line: 3; types: a1: userdata, a2: userdata
    if a1.X ~= 0 and a1.Y ~= 0 and a2.X ~= 0 and a2.Y ~= 0 then
        local v1 = a1.X / a1.Y
        local v2 = a2.X / a2.Y
        local X = if not (a3 == Enum.ScaleType.Fit == (v1 < v2)) then
            a1.Y * v2
        else
            a1.X

        return X / 1280
    end

    return 1
end