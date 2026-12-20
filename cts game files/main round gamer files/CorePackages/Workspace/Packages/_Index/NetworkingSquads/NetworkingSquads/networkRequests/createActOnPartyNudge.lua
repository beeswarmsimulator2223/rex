-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createActOnPartyNudge
-- Decompile time: 1.69 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    return (a1.roduxNetworking.POST(
        "ActOnPartyNudge",
        function(a1, a2) -- Line: 10; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("act-on-party-nudge")):body({
                action = a2.action,
                nudgeId = a2.nudgeId,
                squadId = a2.squadId,
                leaveExisting = a2.leaveExisting,
                partyAttemptId = a2.partyAttemptId,
                squadLocation = a2.squadLocation,
                parentChannelId = a2.parentChannelId,
                universeId = if not (0 < game.GameId) then nil else game.GameId,
                placeId = if not (0 < game.PlaceId) then nil else game.PlaceId,
                gameInstanceId = if game.JobId == "" then nil else game.JobId,
            })
        end
    ))
end