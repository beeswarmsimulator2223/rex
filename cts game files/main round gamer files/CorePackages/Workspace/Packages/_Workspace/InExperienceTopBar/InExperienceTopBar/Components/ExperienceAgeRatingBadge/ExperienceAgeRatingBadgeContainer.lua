-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Components.ExperienceAgeRatingBadge.ExperienceAgeRatingBadgeContainer
-- Decompile time: 1.59 ms

local Parent = (script:FindFirstAncestor("InExperienceTopBar")).Parent
local React = require(Parent.React)
local ExperienceAgeRatingBadgeView = require(script.Parent.ExperienceAgeRatingBadgeView)
local useExperienceAgeRatingBadgeViewModel = require(script.Parent.useExperienceAgeRatingBadgeViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useExperienceAgeRatingBadgeViewModel (val), React (val), ExperienceAgeRatingBadgeView (val)
    local v1 = useExperienceAgeRatingBadgeViewModel(a1)

    if v1 then
        return (React.createElement(ExperienceAgeRatingBadgeView, v1))
    end

    return nil
end