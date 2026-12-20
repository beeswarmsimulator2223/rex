-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createLeaveSquad
-- Decompile time: 1.00 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    local v1 = a1.roduxNetworking.POST(
        "LeaveSquad",
        function(a1, a2) -- Line: 10; upvalues: SQUAD_URL (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("leave")):body({groupUpId = a2.squadId})
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 19
            return {responseBody = {}}
        end)
    end

    return v1
end