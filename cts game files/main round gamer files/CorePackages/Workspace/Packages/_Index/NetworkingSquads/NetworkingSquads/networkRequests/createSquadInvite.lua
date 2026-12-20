-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createSquadInvite
-- Decompile time: 1.84 ms

local HttpService = game:GetService("HttpService")
local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)

require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 7; upvalues: SQUAD_URL (val), HttpService (val)
    local roduxNetworking = a1.roduxNetworking
    local u2 = nil
    local v1 = roduxNetworking.POST(
        "SquadInvite",
        function(a1_2, a2) -- Line: 13; upvalues: a1 (val), u2 (ref), SQUAD_URL (upval), HttpService (upval)
            if a1.useMockedResponse then
                u2 = {
                    responseBody = {
                        channelUpgraded = false,
                        parentChannelId = a2.parentChannelId,
                        results = {
                            {
                                userId = 3447631062,
                                resultStatus = {resultType = "success", message = "message"},
                            },
                        },
                    },
                }
            end

            return (((a1_2(SQUAD_URL):path("group-up")):path("v1")):path("invite")):body({
                groupUpId = a2.squadId,
                invitedUserIds = a2.invitedUserIds,
                parentChannelId = a2.parentChannelId,
                isReparented = a2.isReparented,
                requestId = HttpService:GenerateGUID(),
            })
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 44; upvalues: u2 (ref)
            return u2
        end)
    end

    return v1
end