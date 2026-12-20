-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.resolveMaxCropFraction
-- Decompile time: 1.43 ms

local function isLandscape(a1) -- Line: 14; types: a1: userdata
    return a1.Y < a1.X
end

return function(a1, a2, a3, a4) -- Line: 18; types: a1: userdata, a2: userdata?, a3: number, a4: boolean
    if a2 ~= nil and a1.X ~= 0 and a1.Y ~= 0 then
        local v1

        if a2.Y < a2.X ~= (a1.Y < a1.X) then
            return 0
        end

        if v1 and not a4 then
            return 0
        end

        return a3
    end

    return 0
end