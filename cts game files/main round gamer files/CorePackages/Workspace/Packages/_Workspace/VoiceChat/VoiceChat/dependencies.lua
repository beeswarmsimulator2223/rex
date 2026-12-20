-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.dependencies
-- Decompile time: 1.96 ms

local Parent = script:FindFirstAncestor("VoiceChat").Parent
return {
    SharedFlags = require(Parent.SharedFlags),
    LinkingProtocol = require(Parent.LinkingProtocol),
    Promise = require(Parent.Promise),
    VoiceChatCore = require(Parent.VoiceChatCore),
    CrossExperienceVoice = require(Parent.CrossExperienceVoice),
}