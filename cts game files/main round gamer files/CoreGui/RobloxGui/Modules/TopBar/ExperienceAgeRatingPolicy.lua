-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.ExperienceAgeRatingPolicy
-- Decompile time: 0.70 ms

local CorePackages = game:GetService("CorePackages")
local FFlagExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagExperienceAgeRatingBadge

return {
    keepOutAreaId = "experience-age-rating",
    isEligible = function(a1, a2, a3, a4)
        -- Line: 5
        -- upvalues: FFlagExperienceAgeRatingBadge (val)
        -- types: a1: boolean?, a2: boolean, a3: boolean, a4: boolean
        local v1 = FFlagExperienceAgeRatingBadge

        if v1 then
            v1 = false

            if a1 == true then
                v1 = a2 and a3 and not a4
            end
        end

        return v1
    end,
}