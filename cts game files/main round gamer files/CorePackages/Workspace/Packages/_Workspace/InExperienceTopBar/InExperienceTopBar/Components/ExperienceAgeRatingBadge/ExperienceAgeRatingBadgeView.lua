-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Components.ExperienceAgeRatingBadge.ExperienceAgeRatingBadgeView
-- Decompile time: 2.71 ms

local Parent = script:FindFirstAncestor("InExperienceTopBar").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeSize = Foundation.Enums.BadgeSize
local View = Foundation.View

return function(a1)
    -- Line: 20
    -- upvalues: React (val), View (val), Badge (val), BadgeVariant (val), BadgeShape (val), BadgeSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center auto-xy",
            LayoutOrder = a1.layoutOrder,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
        },
        {
            Rating = React.createElement(
                Badge,
                {
                    text = ("<b>%*</b>"):format(a1.text),
                    variant = BadgeVariant.Contrast,
                    shape = BadgeShape.Pill,
                    size = BadgeSize.Small,
                }
            ),
        }
    )
end