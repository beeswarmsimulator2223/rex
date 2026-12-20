-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createVoteForExperienceInvite
-- Decompile time: 0.71 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    return (a1.roduxNetworking.POST(
        "VoteForExperienceInvite",
        function(a1, a2) -- Line: 9; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("vote-for-experience-invite")):body({
                experienceInviteId = a2.experienceInviteId,
                membershipEntityId = a2.membershipEntityId,
                voteIdentifier = a2.voteIdentifier,
                voteType = a2.voteType,
            })
        end
    ))
end