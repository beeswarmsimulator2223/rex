-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.OptInStatus.SetVoiceChatOptInStatus
-- Decompile time: 0.79 ms

return require((script:FindFirstAncestor("VoiceChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {isUserOptIn = a1}
    end
)