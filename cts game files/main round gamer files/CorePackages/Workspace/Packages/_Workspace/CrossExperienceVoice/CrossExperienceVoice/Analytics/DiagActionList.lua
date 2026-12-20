-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Analytics.DiagActionList
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("CrossExperienceVoice")).Parent
local EventNames = require(script.Parent.EventNames)
local DiagEventTypes = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.DiagEventTypes
local v1 = {}
v1[EventNames.PartyVoiceConnectedParticipantsOnJoin] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("PartyVoiceConnectedParticipantsOnJoinCounter", "PartyVoiceConnectedParticipantsOnJoin"),
}

return v1