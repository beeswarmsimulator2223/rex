-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPageLayout.DetailsPageLayoutUtils
-- Decompile time: 6.53 ms

return {
    computeContentTopOffset = function(a1, a2, a3) -- Line: 10; types: a1: number, a2: number, a3: number
        if a1 <= 0 then
            return 0
        end

        return (math.max(0, a1 / a2 - a3))
    end,
    computeInitialScrollY = function(a1, a2, a3, a4) -- Line: 26; types: a1: number, a2: number, a3: number, a4: number
        return (math.max(0, (if not (a1 <= 0) then math.max(0, a1 / a2 - a3) else 0) - a4))
    end,
    computeInitialScrollYForSize = function(a1, a2) -- Line: 108; types: a1: userdata, a2: table
        local v1
        local fullBleedAspectRatio = a2.fullBleedAspectRatio
        local headerBarHeight = a2.headerBarHeight
        local fullBleedOverlapOffset = a2.fullBleedOverlapOffset
        local hasFullBleed = a2.hasFullBleed
        local bannerBottomVisiblePercent = a2.bannerBottomVisiblePercent
        local v2 = a1.X / fullBleedAspectRatio

        if bannerBottomVisiblePercent == nil then
            local X = a1.X
            v1 = math.max(0, (if not (X <= 0) then math.max(0, X / fullBleedAspectRatio - headerBarHeight) else 0) - fullBleedOverlapOffset)
        else
            v1 = math.max(0, (math.floor(v2 - bannerBottomVisiblePercent * v2)))
        end

        local X_2 = a1.X
        local v3 = math.max(0, (if not (X_2 <= 0) then math.max(0, X_2 / fullBleedAspectRatio - headerBarHeight) else 0) - (if not hasFullBleed then 0 else fullBleedOverlapOffset))

        if v3 == 0 then
            v3 = headerBarHeight
        end

        return (math.min(v1, (math.max(0, (math.min(v3, a1.Y * 0.75)) - headerBarHeight))))
    end,
    computeCanvasPaddingTop = function(a1, a2, a3, a4) -- Line: 62; types: a1: number, a2: boolean, a3: number, a4: number
        local v1 = math.max(0, a1 - (if not a2 then 0 else a3))

        if v1 == 0 then
            v1 = a4
        end

        return v1
    end,
    getNoBannerFadeParams = function(a1) -- Line: 40; types: a1: number
        return (math.max(60, a1 * 1.5))
    end,
    getHeaderFadeParams = function(a1, a2, a3) -- Line: 80; types: a1: number, a2: number, a3: number
        local v1 = math.max(0, a1 - a3)
        local v2 = false

        if a2 > 0 then
            v2 = a2 < a1
        end

        local v3 = if not v2 then
            math.max(1, (a1 - v1) / 3)
        else
            math.max(1, a2 - v1)

        return v1, v3
    end,
    shouldShowStickyBar = function(a1, a2, a3, a4) -- Line: 48; types: a1: number, a2: number, a3: number, a4: number
        local v1 = a3 + a4 <= a1
        local v2 = true

        if not (a2 < a1) then
            v2 = v1
        end

        return v2
    end,
}