-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.momentLayout
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.Foundation)

return {
    AVATAR_SIZE = 30,
    BOTTOM_UI_MAX_SIZE = Vector2.new(600, (1 / 0)),
    USERNAME_SHIMMER = Vector2.new(160, 16),
    getInfoBottomGap = function(a1, a2, a3) -- Line: 20; types: a2: number, a3: number
        if a2 > 0 then
            return a1.Padding.Medium
        end

        return (math.max(a1.Padding.XLarge, a3))
    end,
}