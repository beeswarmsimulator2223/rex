-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Util.MathUtil
-- Decompile time: 0.89 ms

return {
    lerp = function(a1, a2, a3) -- Line: 5; types: a1: number, a2: number, a3: number
        return a2 * a3 + a1 * (1 - a3)
    end,
    inverseLerp = function(a1, a2, a3) -- Line: 9; types: a1: number, a2: number, a3: number
        if a2 - a1 ~= 0 then
            return (a3 - a1) / (a2 - a1)
        end

        return 0
    end,
    signedPow = function(a1, a2) -- Line: 13; types: a1: number, a2: number
        return (math.pow(math.abs(a1), a2)) * math.sign(a1)
    end,
    log = function(a1, a2) -- Line: 17; types: a1: number, a2: number
        if a1 == 10 then
            return (math.log10(a2))
        end

        return (math.log(a2)) / math.log(a1)
    end,
    roundToNearest = function(a1, a2) -- Line: 25; types: a1: number, a2: number
        return math.round(a1 / a2) * a2
    end,
}