-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createGetExperienceInvite
-- Decompile time: 0.57 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    return (a1.roduxNetworking.GET(
        "GetExperienceInvite",
        function(a1, a2) -- Line: 9; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("get-experience-invite-status")):queryArgs({
                membershipEntityId = a2.membershipEntityId,
                experienceInviteId = a2.experienceInviteId,
            })
        end
    ))
end