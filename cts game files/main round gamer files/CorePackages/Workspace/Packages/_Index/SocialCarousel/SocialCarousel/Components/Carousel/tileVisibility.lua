-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.tileVisibility
-- Decompile time: 1.55 ms

return {
    MIN_VISIBLE_FRACTION = 0.7,
    tileVisibilityFraction = function(a1, a2, a3, a4, a5) -- Line: 6; types: a1: number, a2: number, a3: number, a4: number, a5: number
        if not (a1 < 1) and not (a4 <= 0) and not (a3 <= 0) then
            local v1 = (a1 - 1) * (a4 + a5)
            return math.max(0, (math.min(v1 + a4, a2 + a3)) - (math.max(v1, a2)))
                / a4
        end

        return 0
    end,
    verticalVisibilityFraction = function(a1, a2, a3, a4) -- Line: 25; types: a1: number, a2: number, a3: number, a4: number
        if not (a2 <= 0) and not (a4 <= 0) then
            return math.max(0, (math.min(a1 + a2, a3 + a4)) - (math.max(a1, a3)))
                / a2
        end

        return 0
    end,
    isAtLeast70PercentVerticallyVisible = function(a1, a2, a3, a4) -- Line: 40; types: a1: number, a2: number, a3: number, a4: number
        return (if a2 <= 0 then
            0
        else
            if not (a4 <= 0) then
                math.max(0, (math.min(a1 + a2, a3 + a4)) - (math.max(a1, a3)))
                    / a2
            else
                0)
            >= 0.7
    end,
    isAtLeast70PercentVisible = function(a1, a2, a3, a4, a5) -- Line: 49; types: a1: number, a2: number, a3: number, a4: number, a5: number
        local v1

        if a1 < 1 or a4 <= 0 then
            v1 = 0
        elseif not (a3 <= 0) then
            local v2 = (a1 - 1) * (a4 + a5)
            v1 = math.max(0, (math.min(v2 + a4, a2 + a3)) - (math.max(v2, a2)))
                / a4
        else
            v1 = 0
        end

        return v1 >= 0.7
    end,
}