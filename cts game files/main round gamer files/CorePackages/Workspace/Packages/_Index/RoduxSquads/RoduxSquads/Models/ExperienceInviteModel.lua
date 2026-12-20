-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Models.ExperienceInviteModel
-- Decompile time: 7.03 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Parent = RoduxSquads.Parent
local t = require(Parent.t)
local ExperienceInviteState = require(RoduxSquads.Enums.ExperienceInviteState)
local ExperienceInviteVoteType = require(RoduxSquads.Enums.ExperienceInviteVoteType)
local ExperienceInviteType = require(RoduxSquads.Enums.ExperienceInviteType)
local FFlagEnablePrivatePartyAcceptInvite = require(Parent.SharedFlags).FFlagEnablePrivatePartyAcceptInvite

local function getSpotsTaken(a1) -- Line: 12; upvalues: ExperienceInviteVoteType (val); types: a1: table
    local v1 = 0
    local v2 = #a1

    for i = 1, v2 do
        if a1[i].voteType == ExperienceInviteVoteType.Accept then
            v1 = v1 + 1
        end
    end

    return v1
end

local u26 = {}

function u26.new(a1) -- Line: 32; upvalues: u26 (val)
    assert((u26.isValid(a1)))

    u26.__index = u26
    setmetatable(a1, u26)

    return a1
end

function u26.mock(a1)
    -- Line: 44
    -- upvalues: ExperienceInviteVoteType (val), u26 (val), ExperienceInviteState (val)
    -- upvalues: FFlagEnablePrivatePartyAcceptInvite (val), ExperienceInviteType (val)
    local v1 = a1 or {}
    local votes = v1.votes
        or {
            {
                userId = 456,
                voteIdentifier = "voteIdentifier",
                voteType = ExperienceInviteVoteType.Accept,
            },
        }
    local v2 = 0
    local v3 = #votes

    for i = 1, v3 do
        if votes[i].voteType == ExperienceInviteVoteType.Accept then
            v2 = v2 + 1
        end
    end

    local new = u26.new
    local v4 = {
        createdAtTime = v1.createdAtTime or "2024-07-19T21:02:47.777+00:00",
        experienceInviteId = v1.experienceInviteId or "987",
    }
    local experienceDetail = v1.experienceDetail or {placeId = 15308759682, gameInstanceId = "instanceId"}
    v4.experienceDetail = experienceDetail
    v4.inviterId = v1.inviterId or 123456
    v4.membershipEntityId = v1.membershipEntityId or "54321"
    v4.spotsTaken = v2
    local state = v1.state or ExperienceInviteState.Active
    v4.state = state
    v4.totalSpots = v1.totalSpots or 6
    v4.versionId = v1.version or 1
    v4.votes = votes
    v3 = new(v4)

    if FFlagEnablePrivatePartyAcceptInvite then
        local inviteType = v1.inviteType or ExperienceInviteType.PlayWithPartyInPublicServer
        v3.inviteType = inviteType
    end

    return v3
end

function u26.format(a1)
    -- Line: 79
    -- upvalues: u26 (val), ExperienceInviteVoteType (val), FFlagEnablePrivatePartyAcceptInvite (val)
    -- upvalues: ExperienceInviteType (val)
    local votes = a1.votes
    local new = u26.new
    local v1 = {
        createdAtTime = a1.createdAtTime,
        experienceDetail = a1.experienceDetail,
        experienceInviteId = a1.experienceInviteId,
        inviterId = a1.inviterId,
        membershipEntityId = a1.membershipEntityId,
    }
    local v2 = 0
    local v3 = #votes

    for i = 1, v3 do
        if votes[i].voteType == ExperienceInviteVoteType.Accept then
            v2 = v2 + 1
        end
    end

    v1.spotsTaken = v2
    v1.state = a1.state
    v1.totalSpots = a1.totalSpots
    v1.versionId = a1.versionId
    v1.votes = votes
    local v4 = new(v1)

    if FFlagEnablePrivatePartyAcceptInvite then
        local inviteType = a1.inviteType or ExperienceInviteType.PlayWithPartyInPublicServer
        v4.inviteType = inviteType
    end

    return v4
end

u26.isValid = t.strictInterface({
    createdAtTime = t.string,
    experienceDetail = t.interface({placeId = t.number, gameInstanceId = t.optional(t.string)}),
    experienceInviteId = t.string,
    inviterId = t.number,
    membershipEntityId = t.string,
    spotsTaken = t.number,
    state = t.string,
    totalSpots = t.number,
    versionId = t.number,
    votes = t.array(
        t.interface({
            userId = t.number,
            voteIdentifier = t.optional(t.string),
            voteType = t.string,
        })
    ),
    inviteType = t.optional(t.union(t.literal(ExperienceInviteType.PlayWithPartyInPublicServer), t.literal(ExperienceInviteType.PlayWithPartyInPrivatePartyServer))),
})

return u26