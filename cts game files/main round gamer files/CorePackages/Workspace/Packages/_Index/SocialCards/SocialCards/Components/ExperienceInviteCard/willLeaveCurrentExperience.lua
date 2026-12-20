-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.willLeaveCurrentExperience
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("SocialCards")).Parent
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies

return function() -- Line: 7; upvalues: isSubjectToDesktopPolicies (val)
    local v1 = false

    if 0 < game.GameId then
        v1 = not isSubjectToDesktopPolicies()
    end

    return v1
end