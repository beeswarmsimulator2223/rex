-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.getSmartFillScaleType
-- Decompile time: 1.32 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local resolveMaxCropFraction = require(MomentsCommon.Utils.resolveMaxCropFraction)
local FFlagMomentsSmartVideoFillLandscape = require(MomentsCommon.Flags.FFlagMomentsSmartVideoFillLandscape)
local FIntMomentsMaxVideoCropPercent = require(MomentsCommon.Flags.FIntMomentsMaxVideoCropPercent)

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: resolveMaxCropFraction (val), FIntMomentsMaxVideoCropPercent (val)
    -- upvalues: FFlagMomentsSmartVideoFillLandscape (val)
    -- types: a2: userdata, a3: userdata?, a4: number?
    if a1 == Enum.ScaleType.Fit and a3 ~= nil and a3.X ~= 0 and a3.Y ~= 0 then
        local v1 = resolveMaxCropFraction(a2, a3, a4 or math.clamp(FIntMomentsMaxVideoCropPercent, 0, 100) / 100, FFlagMomentsSmartVideoFillLandscape)

        if v1 <= 0 then
            return a1
        end

        if v1 >= 1 then
            return Enum.ScaleType.Crop
        end

        local v2 = a2.X / a2.Y
        local v3 = a3.X / a3.Y

        if (math.max(v2 / v3, v3 / v2)) <= 1 / (1 - v1) then
            return Enum.ScaleType.Crop
        end

        return a1
    end

    return a1
end