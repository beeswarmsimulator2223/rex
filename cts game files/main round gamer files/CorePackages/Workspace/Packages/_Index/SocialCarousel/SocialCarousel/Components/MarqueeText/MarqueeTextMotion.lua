-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.MarqueeText.MarqueeTextMotion
-- Decompile time: 2.73 ms

local u0 = {ar = true, fa = true, he = true, ur = true}
return {
    DEFAULT_SPEED = 25,
    DEFAULT_MAX_LOOPS = 2,
    GAP = 24,
    textDirectionFromLocale = function(a1) -- Line: 19; upvalues: u0 (val); types: a1: string
        if u0[string.lower(string.match(a1, "^([^%-]+)") or a1)] then
            return Enum.TextDirection.RightToLeft
        end

        return Enum.TextDirection.LeftToRight
    end,
    travelDistance = function(a1, a2) -- Line: 29; types: a1: number, a2: number
        if not (a1 <= 0) and not (a2 <= 0) then
            return (math.max(a1 + 24, a2))
        end

        return 0
    end,
    overflows = function(a1, a2) -- Line: 37; types: a1: number, a2: number
        local v1 = false

        if a2 > 0 then
            v1 = a2 < a1
        end

        return v1
    end,
    advance = function(a1, a2, a3, a4, a5) -- Line: 41; types: a1: table, a2: number, a3: number, a4: number, a5: number
        if not a1.finished and not (a2 <= 0) and not (a5 <= 0) then
            if not (a3 <= 0) and not (a4 <= 0) then
                if a2 <= a1.offset then
                    return a1
                end

                local v1 = a1.offset + a3 * a4
                local loopsCompleted = a1.loopsCompleted

                while a2 <= v1 do
                    if not (loopsCompleted < a5) then
                        break
                    end

                    v1 = v1 - a2
                    loopsCompleted = loopsCompleted + 1
                end

                if a5 <= loopsCompleted then
                    return {offset = 0, finished = true, loopsCompleted = loopsCompleted}
                end

                return {finished = false, offset = v1, loopsCompleted = loopsCompleted}
            end

            return a1
        end

        return {offset = 0, finished = true, loopsCompleted = a1.loopsCompleted}
    end,
    signedOffset = function(a1, a2) -- Line: 87; types: a1: number
        if a2 == Enum.TextDirection.RightToLeft then
            return a1
        end

        return -a1
    end,
}