-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Models.SquadModel
-- Decompile time: 2.95 ms

local Parent = script:FindFirstAncestor("RoduxSquads").Parent
local SquadInviteeModel = require(script.Parent.SquadInviteeModel)
local SquadMemberModel = require(script.Parent.SquadMemberModel)
local SquadSelfPermissionsModel = require(script.Parent.SquadSelfPermissionsModel)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local FFlagEnableSquadRegroupExperimentation = require(Parent.SharedFlags).FFlagEnableSquadRegroupExperimentation
local u31 = {}

function u31.new(a1) -- Line: 15; upvalues: u31 (val)
    assert((u31.isValid(a1)))

    u31.__index = u31
    setmetatable(a1, u31)

    return a1
end

function tryGetSquadId(a1) -- Line: 28
    return a1.groupUpId or a1.squadId
end

function u31.mock(a1)
    -- Line: 32
    -- upvalues: Cryo (val), SquadMemberModel (val), SquadInviteeModel (val), u31 (val)
    -- upvalues: FFlagEnableSquadRegroupExperimentation (val)
    local v1 = a1 or {}
    return (u31.new({
        squadId = tryGetSquadId(v1) or "12345",
        initiatorId = v1.initiatorId or 54321,
        createdAtTime = v1.createdAtTime or "2024-07-19T21:02:47.777+00:00",
        updatedAtTime = v1.updatedAtTime or "2024-07-19T21:02:47.777+00:00",
        deletedAtTime = v1.deletedAtTime,
        parentChannelId = v1.parentChannelId or "23456",
        members = Cryo.List.map(
            v1.members or {{userId = 1234}},
            function(a1) -- Line: 35; upvalues: SquadMemberModel (upval)
                return SquadMemberModel.mock(a1)
            end
        ),
        invitees = Cryo.List.map(
            v1.invitees or {{userId = 2345, invitedAtTimestampMs = 3333333}},
            function(a1) -- Line: 41; upvalues: SquadInviteeModel (upval)
                return SquadInviteeModel.mock(a1)
            end
        ),
        selfPermissions = if not FFlagEnableSquadRegroupExperimentation then
            nil
        else
            v1.selfPermissions or {canSeeRegroupPromptToast = false, canSeeRegroupJoinButton = false},
    }))
end

function u31.format(a1)
    -- Line: 68
    -- upvalues: Cryo (val), SquadMemberModel (val), SquadInviteeModel (val), u31 (val)
    -- upvalues: FFlagEnableSquadRegroupExperimentation (val)
    return (u31.new({
        createdAtTime = a1.createdAtTime,
        deletedAtTime = a1.deletedAtTime,
        initiatorId = a1.initiatorId,
        invitees = Cryo.List.map(
            a1.invitees,
            function(a1) -- Line: 73; upvalues: SquadInviteeModel (upval)
                return SquadInviteeModel.format(a1)
            end
        ),
        members = Cryo.List.map(
            a1.members,
            function(a1) -- Line: 69; upvalues: SquadMemberModel (upval)
                return SquadMemberModel.format(a1)
            end
        ),
        parentChannelId = a1.parentChannelId,
        squadId = tryGetSquadId(a1),
        updatedAtTime = a1.updatedAtTime,
        selfPermissions = if not FFlagEnableSquadRegroupExperimentation then nil else a1.selfPermissions,
    }))
end

local strictInterface = t.strictInterface
local v1 = {
    createdAtTime = t.string,
    deletedAtTime = t.optional(t.string),
    initiatorId = t.number,
    invitees = t.array(SquadInviteeModel.isValid),
    members = t.array(SquadMemberModel.isValid),
    parentChannelId = t.string,
    squadId = t.string,
    updatedAtTime = t.string,
}
local none = if not FFlagEnableSquadRegroupExperimentation then
    t.none
else
    t.optional(SquadSelfPermissionsModel.isValid)
v1.selfPermissions = none
u31.isValid = strictInterface(v1)

return u31