-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.previewPopoverMath
-- Decompile time: 1.14 ms

return {
    getCenterOffsetX = function(a1) -- Line: 42; types: a1: table
        local v1 = a1.containerPosition + a1.ratio * a1.containerWidth
        local v2 = a1.insetLeft + a1.margin
        local v3 = a1.screenWidth - a1.insetRight - a1.margin
        local v4 = v3 - v2

        if not (v4 <= 0) and not (a1.popoverWidth <= 0) then
            local v5 = v2 + a1.popoverWidth / 2
            local v6 = v3 - a1.popoverWidth / 2

            return (if not (v6 < v5) then math.clamp(v1, v5, v6) else v2 + v4 / 2)
                - a1.containerPosition
        end

        return v1 - a1.containerPosition
    end,
}