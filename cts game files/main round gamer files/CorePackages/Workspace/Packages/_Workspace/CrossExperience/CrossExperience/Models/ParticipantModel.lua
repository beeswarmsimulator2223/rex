-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Models.ParticipantModel
-- Decompile time: 3.47 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)
local FFlagEnablePartyVoiceChangersInLua = dependencies.SharedFlags.FFlagEnablePartyVoiceChangersInLua
local t = dependencies.t
local u11 = {}

function u11.new(a1) -- Line: 10; upvalues: u11 (val)
    assert((u11.isValid(a1)))

    u11.__index = u11
    setmetatable(a1, u11)

    return a1
end

function u11.format(a1) -- Line: 22; upvalues: u11 (val), FFlagEnablePartyVoiceChangersInLua (val)
    return (u11.new({
        userId = a1.userId,
        isLocalUser = a1.isLocalUser,
        username = a1.username,
        displayname = a1.displayname,
        isMuted = a1.isMuted,
        isMutedLocally = a1.isMutedLocally,
        isVoiceChangerActive = if not FFlagEnablePartyVoiceChangersInLua then nil else a1.isVoiceChangerActive,
        isVoiceChangerHearMyselfActive = if not FFlagEnablePartyVoiceChangersInLua then nil else a1.isVoiceChangerHearMyselfActive,
        selectedVoicePack = if not FFlagEnablePartyVoiceChangersInLua then nil else a1.selectedVoicePack,
    }))
end

local v1 = if not FFlagEnablePartyVoiceChangersInLua then
    t.strictInterface({
        userId = t.number,
        isLocalUser = t.boolean,
        username = t.string,
        displayname = t.string,
        isMuted = t.boolean,
        isMutedLocally = t.boolean,
    })
else
    t.strictInterface({
        userId = t.number,
        isLocalUser = t.boolean,
        username = t.string,
        displayname = t.string,
        isMuted = t.boolean,
        isMutedLocally = t.boolean,
        isVoiceChangerActive = t.boolean,
        isVoiceChangerHearMyselfActive = t.boolean,
        selectedVoicePack = t.string,
    })
u11.isValid = v1

return u11