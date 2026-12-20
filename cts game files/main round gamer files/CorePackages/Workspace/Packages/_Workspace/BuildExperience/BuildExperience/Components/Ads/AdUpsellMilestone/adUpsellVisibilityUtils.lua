-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdUpsellMilestone.adUpsellVisibilityUtils
-- Decompile time: 1.72 ms

return {
    isCardVisibleInScrollViewport = function(a1, a2) -- Line: 1; types: a1: userdata, a2: userdata
        local AbsoluteWindowSize = a1.AbsoluteWindowSize
        local AbsoluteSize = a2.AbsoluteSize

        if a1.Visible
            and a2.Visible
            and not (AbsoluteWindowSize.X <= 0)
            and not (AbsoluteWindowSize.Y <= 0) then
            if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                local AbsolutePosition_2 = a1.AbsolutePosition
                local v1 = AbsolutePosition_2 + AbsoluteWindowSize
                local AbsolutePosition = a2.AbsolutePosition
                local v2 = AbsolutePosition + AbsoluteSize
                local v3 = false

                if AbsolutePosition_2.X < v2.X then
                    v3 = false

                    if AbsolutePosition.X < v1.X then
                        v3 = false

                        if AbsolutePosition_2.Y < v2.Y then
                            v3 = AbsolutePosition.Y < v1.Y
                        end
                    end
                end

                return v3
            end

            return false
        end

        return false
    end,
}