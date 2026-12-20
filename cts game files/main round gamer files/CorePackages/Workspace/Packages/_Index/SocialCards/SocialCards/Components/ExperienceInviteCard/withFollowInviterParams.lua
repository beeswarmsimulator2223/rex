-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.withFollowInviterParams
-- Decompile time: 0.36 ms

require(script.Parent.InviteTypes)
return function(a1, a2, a3) -- Line: 8; types: a2: string, a3: string?
    if a3 ~= nil and a2 ~= a3 then
        return {
            placeId = a1.placeId,
            launchData = a1.launchData,
            followUserId = a2,
            referredByPlayerId = a2,
        }
    end

    return a1
end