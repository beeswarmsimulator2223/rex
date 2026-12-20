-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.setHumanoidDescriptionColorsFromBodyColor3s
-- Decompile time: 0.94 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION = require(AvatarExperienceCommon.Constants).BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION

return function(a1, a2) -- Line: 6; upvalues: BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION (val)
    if a2 then
        for i, j in a2 do
            a1[BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION[i]] = j
        end
    end
end