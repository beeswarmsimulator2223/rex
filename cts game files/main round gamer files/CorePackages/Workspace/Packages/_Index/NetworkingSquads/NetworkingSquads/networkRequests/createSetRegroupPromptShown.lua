-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createSetRegroupPromptShown
-- Decompile time: 0.74 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    return (a1.roduxNetworking.POST(
        "SetRegroupPromptShown",
        function(a1, a2) -- Line: 10; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("set-regroup-prompt-shown")):body({groupUpId = a2.groupUpId})
        end
    ))
end