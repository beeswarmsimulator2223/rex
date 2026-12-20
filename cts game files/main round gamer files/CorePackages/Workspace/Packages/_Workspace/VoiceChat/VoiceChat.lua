-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat
-- Decompile time: 1.97 ms

local Constants = require(script.Constants)
require(script.Utils.GetIcon)

return {
    AgeVerificationOverlay = require(script.AgeVerificationOverlay),
    Constants = Constants,
    OptInStatus = require(script.OptInStatus),
    Flags = require(script.Flags),
    GetInformedOfBan = require(script.Requests.GetInformedOfBan),
    GetUserSettings = require(script.Requests.GetUserSettings),
    PostInformedOfBan = require(script.Requests.PostInformedOfBan),
    PostSeenAvatarVideoModal = require(script.Requests.PostSeenAvatarVideoModal),
    PostUserOptIn = require(script.Requests.PostUserOptIn),
    Utils = require(script.Utils),
    GlobalVoiceManager = require(script.GlobalVoiceManager),
    ["jest.config"] = script["jest.config"],
}