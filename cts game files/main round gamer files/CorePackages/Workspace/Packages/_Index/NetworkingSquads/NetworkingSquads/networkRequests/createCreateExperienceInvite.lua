-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createCreateExperienceInvite
-- Decompile time: 1.17 ms

local HttpService = game:GetService("HttpService")
local SQUAD_URL = require(script.Parent.Parent.SQUAD_URL)

require(script.Parent.Parent.networkingSquadTypes)

local Packages = script:FindFirstAncestor("Packages")
local FFlagEnableSquadRegroupExperimentation = require(Packages.SharedFlags).FFlagEnableSquadRegroupExperimentation
local FFlagEnablePrivatePartyStartJoin = (require(Packages.SharedFlags)).FFlagEnablePrivatePartyStartJoin

return function(a1)
    -- Line: 11
    -- upvalues: SQUAD_URL (val), HttpService (val), FFlagEnableSquadRegroupExperimentation (val)
    -- upvalues: FFlagEnablePrivatePartyStartJoin (val)
    return (a1.roduxNetworking.POST(
        "CreateExperienceInvite",
        function(a1, a2)
            -- Line: 15
            -- upvalues: SQUAD_URL (upval), HttpService (upval), FFlagEnableSquadRegroupExperimentation (upval)
            -- upvalues: FFlagEnablePrivatePartyStartJoin (upval)
            return (((a1(SQUAD_URL):path("group-up")):path("v1")):path("invite-to-experience")):body({
                membershipEntityId = a2.membershipEntityId,
                placeId = a2.placeId,
                requestId = HttpService:GenerateGUID(false),
                voteIdentifier = a2.voteIdentifier,
                source = if not FFlagEnableSquadRegroupExperimentation then nil else a2.source,
                inviteType = if not FFlagEnablePrivatePartyStartJoin then nil else a2.inviteType,
            })
        end
    ))
end