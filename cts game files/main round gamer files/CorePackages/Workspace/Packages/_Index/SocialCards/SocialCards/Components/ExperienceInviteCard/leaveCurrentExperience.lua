-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.leaveCurrentExperience
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("SocialCards")).Parent
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies

return function() -- Line: 7; upvalues: isSubjectToDesktopPolicies (val)
    if 0 < game.GameId and not isSubjectToDesktopPolicies() then
        game:Shutdown()
    end
end