-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.Policies.AveragePropagation
-- Decompile time: 0.91 ms

return {
    new = function(a1) -- Line: 37; types: a1: table?
        local v1 = a1 or {}
        local u5 = v1.sampleInterval or 8
        local u7 = v1.driftThreshold or 8
        local u8 = 0
        local u10 = v1.initialAverage or 0

        return {
            recordMeasurementAndShouldUpdateEstimates = function(a1) -- Line: 45; upvalues: u8 (ref), u5 (val), u10 (ref), u7 (val); types: a1: number
                u8 = u8 + 1

                if u8 < u5 or (math.abs(a1 - u10)) < u7 then
                    return false
                end

                u10 = a1
                u8 = 0

                return true
            end,
        }
    end,
}