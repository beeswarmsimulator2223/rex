-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createJoinSquad
-- Decompile time: 1.52 ms

local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)
require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 5; upvalues: SQUAD_URL (val)
    local roduxNetworking = a1.roduxNetworking
    local u2 = nil
    local v1 = roduxNetworking.POST(
        "JoinSquad",
        function(a1_2, a2) -- Line: 11; upvalues: a1 (val), u2 (ref), SQUAD_URL (upval)
            if a1.useMockedResponse then
                u2 = {
                    responseBody = {
                        groupUp = {
                            initiatorId = 3447631062,
                            groupUpId = a2.squadId,
                            createdAtTime = tostring((os.clock()) * 1000),
                            updatedAtTime = tostring((os.clock()) * 1000),
                            parentChannelId = a2.parentChannelId,
                            members = {
                                {userId = 3447631062, rank = 0},
                                {userId = 2591622000, rank = 1},
                                {userId = 3447649029, rank = 2},
                                {userId = 3447641701, rank = 3},
                                {userId = 3447635964, rank = 4},
                                {userId = 3447642362, rank = 5},
                            },
                        },
                    },
                }
            end

            return (((a1_2(SQUAD_URL):path("group-up")):path("v1")):path("join")):body({
                groupUpId = a2.squadId,
                leaveExisting = a2.leaveExisting,
                squadLocation = a2.squadLocation,
            })
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 62; upvalues: u2 (ref)
            return u2
        end)
    end

    return v1
end