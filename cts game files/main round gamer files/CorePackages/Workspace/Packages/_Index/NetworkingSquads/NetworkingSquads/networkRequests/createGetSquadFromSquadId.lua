-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createGetSquadFromSquadId
-- Decompile time: 1.07 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    local roduxNetworking = a1.roduxNetworking
    local u2 = nil
    local v1 = roduxNetworking.GET(
        "GetSquadFromSquadId",
        function(a1_2, a2) -- Line: 11; upvalues: a1 (val), u2 (ref), SQUAD_URL (upval)
            if a1.useMockedResponse then
                u2 = {responseBody = {groupUp = a2.mockedSquad}}
            end

            return (((a1_2(SQUAD_URL):path("group-up")):path("v1")):path("status")):queryArgs({groupUpId = a2.squadId})
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 28; upvalues: u2 (ref)
            return u2
        end)
    end

    return v1
end