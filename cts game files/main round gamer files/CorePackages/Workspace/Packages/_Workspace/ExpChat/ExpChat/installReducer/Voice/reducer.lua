-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Voice.reducer
-- Decompile time: 0.87 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
return (require(Parent.Rodux)).combineReducers({
    participants = if not (require(Parent.SharedFlags)).GetFFlagExpChatUseVoiceParticipantsStore() then
        require(script.Parent.participants)
    else
        nil,
    participantsMuted = require(script.Parent.participantsMuted),
    isEnabled = require(script.Parent.isEnabled),
    isVoiceUIVisible = require(script.Parent.isVoiceUIVisible),
})