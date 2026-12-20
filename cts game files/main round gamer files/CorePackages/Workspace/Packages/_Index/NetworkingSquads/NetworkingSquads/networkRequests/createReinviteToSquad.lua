-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createReinviteToSquad
-- Decompile time: 0.78 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 4; upvalues: SQUAD_URL (val)
    return (a1.roduxNetworking.POST(
        "ReinviteToSquad",
        function(a1, a2) -- Line: 9; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("reinvite")):body({groupUpId = a2.squadId})
        end
    ))
end