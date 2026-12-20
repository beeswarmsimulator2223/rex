-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.createRequestThunks
-- Decompile time: 2.23 ms

require(script.Parent.networkingSquadTypes)

local networkRequests = script.Parent.networkRequests
local createCreateOrJoinSquad = require(networkRequests.createCreateOrJoinSquad)
local createGetSquadActive = require(networkRequests.createGetSquadActive)
local createGetSquadFromSquadId = require(networkRequests.createGetSquadFromSquadId)
local createJoinSquad = require(networkRequests.createJoinSquad)
local createActOnPartyNudge = require(networkRequests.createActOnPartyNudge)
local createLeaveSquad = require(networkRequests.createLeaveSquad)
local createSquadInvite = require(networkRequests.createSquadInvite)
local createCreateExperienceInvite = require(networkRequests.createCreateExperienceInvite)
local createGetExperienceInvite = require(networkRequests.createGetExperienceInvite)
local createVoteForExperienceInvite = require(networkRequests.createVoteForExperienceInvite)
local createSendSquadVoiceAbuseReport = require(networkRequests.createSendSquadVoiceAbuseReport)
local createReinviteToSquad = require(networkRequests.createReinviteToSquad)
local createSetRegroupPromptShown = require(networkRequests.createSetRegroupPromptShown)

return function(a1)
    -- Line: 25
    -- upvalues: createCreateOrJoinSquad (val), createGetSquadActive (val), createGetSquadFromSquadId (val)
    -- upvalues: createJoinSquad (val), createActOnPartyNudge (val), createLeaveSquad (val), createSquadInvite (val)
    -- upvalues: createCreateExperienceInvite (val), createGetExperienceInvite (val)
    -- upvalues: createVoteForExperienceInvite (val), createReinviteToSquad (val), createSendSquadVoiceAbuseReport (val)
    -- upvalues: createSetRegroupPromptShown (val)
    return {
        CreateOrJoinSquad = createCreateOrJoinSquad(a1),
        GetSquadActive = createGetSquadActive(a1),
        GetSquadFromSquadId = createGetSquadFromSquadId(a1),
        JoinSquad = createJoinSquad(a1),
        ActOnPartyNudge = createActOnPartyNudge(a1),
        LeaveSquad = createLeaveSquad(a1),
        SquadInvite = createSquadInvite(a1),
        CreateExperienceInvite = createCreateExperienceInvite(a1),
        GetExperienceInvite = createGetExperienceInvite(a1),
        VoteForExperienceInvite = createVoteForExperienceInvite(a1),
        ReinviteToSquad = createReinviteToSquad(a1),
        SendSquadVoiceAbuseReport = createSendSquadVoiceAbuseReport(a1),
        SetRegroupPromptShown = createSetRegroupPromptShown(a1),
    }
end